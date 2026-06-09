From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/facter: rewrite facter-changes in Python
Date: Tue, 09 Jun 2026 16:49:47 +0000
Message-ID: <530006.patch.2b417545672b@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/2b417545672b74c9175b42ccbaa9aea6e69be492
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - replace the shell implementation with a Python script
  - require --flake or -F for flake mode
---
 nixos/modules/hardware/facter/debug.nix       | 135 +---------------
 .../modules/hardware/facter/facter-changes.py | 148 ++++++++++++++++++
 nixos/modules/hardware/facter/facter.md       |   4 +-
 3 files changed, 152 insertions(+), 135 deletions(-)
 create mode 100644 nixos/modules/hardware/facter/facter-changes.py

diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
index 194a645733e4..078dd7de3539 100644
--- a/nixos/modules/hardware/facter/debug.nix
+++ b/nixos/modules/hardware/facter/debug.nix
@@ -84,140 +84,9 @@
 
     changes = pkgs.writeShellApplication {
       name = "facter-changes";
-      runtimeInputs = [
-        config.nix.package
-        pkgs.jq
-      ];
+      runtimeInputs = [ config.nix.package ];
       text = ''
-        set -euo pipefail
-
-        usage() {
-          cat <<'EOF'
-        Usage:
-          facter-changes <flake-config-ref>
-          facter-changes -I nixos-config=./configuration.nix [nix-instantiate args...]
-
-        Examples:
-          facter-changes .#nixosConfigurations.badxps
-          facter-changes -I nixos-config=./configuration.nix
-        EOF
-        }
-
-        is_flake_ref() {
-          case "$1" in
-            *'#'*|/*|git+file:*|path:*)
-              return 0
-              ;;
-            *)
-              return 1
-              ;;
-          esac
-        }
-
-        normalize_flake_target() {
-          local target="$1"
-          local suffix=".config.hardware.facter.debug.changes"
-
-          if [ "''${target%"$suffix"}" != "$target" ]; then
-            printf '%s\n' "''${target%"$suffix"}"
-          else
-            printf '%s\n' "$target"
-          fi
-        }
-
-        eval_flake_value() {
-          local target="$1"
-          local option="$2"
-          nix eval --json "''${target}.config.''${option}" 2>/dev/null
-        }
-
-        eval_flake_changes() {
-          local target="$1"
-          nix eval --json "''${target}.config.hardware.facter.changes"
-        }
-
-        eval_legacy_value() {
-          local option="$1"
-          shift
-          nix-instantiate '<nixpkgs/nixos>' \
-            --eval \
-            --strict \
-            --json \
-            -A "config.''${option}" \
-            "$@" 2>/dev/null
-        }
-
-        eval_legacy_changes() {
-          nix-instantiate '<nixpkgs/nixos>' \
-            --eval \
-            --strict \
-            --json \
-            -A config.hardware.facter.changes \
-            "$@"
-        }
-
-        if [ "$#" -eq 0 ]; then
-          usage >&2
-          exit 1
-        fi
-
-        mode=""
-        flake_target=""
-        legacy_args=()
-
-        if is_flake_ref "$1"; then
-          mode="flake"
-          flake_target="$(normalize_flake_target "$1")"
-          shift
-
-          if [ "$#" -ne 0 ]; then
-            echo "facter-changes: unexpected extra arguments in flake mode" >&2
-            usage >&2
-            exit 1
-          fi
-        else
-          mode="legacy"
-          legacy_args=("$@")
-        fi
-
-        if [ "$mode" = "flake" ]; then
-          changes_json="$(eval_flake_changes "$flake_target")"
-        else
-          changes_json="$(eval_legacy_changes "''${legacy_args[@]}")"
-        fi
-
-        jq -c 'to_entries[]' <<<"$changes_json" | while IFS= read -r entry; do
-          option="$(jq -r '.key' <<<"$entry")"
-          desired_json="$(jq -c '.value' <<<"$entry")"
-
-          if [ "$mode" = "flake" ]; then
-            if effective_json="$(eval_flake_value "$flake_target" "$option")"; then
-              :
-            else
-              effective_json="<unavailable>"
-            fi
-          else
-            if effective_json="$(eval_legacy_value "$option" "''${legacy_args[@]}")"; then
-              :
-            else
-              effective_json="<unavailable>"
-            fi
-          fi
-
-          if [ "$(jq -r 'type' <<<"$desired_json")" = "object" ]; then
-            jq -r 'to_entries[] | "# facter \(.key) = \(.value | tojson)"' <<<"$desired_json"
-          else
-            printf '# facter %s = %s\n' "$option" "$desired_json"
-          fi
-
-          if [ "$effective_json" = "<unavailable>" ]; then
-            printf '%s = <unavailable>\n' "$option"
-          else
-            printf '%s = %s\n' "$option" "$effective_json"
-          fi
-
-          printf '\n'
-        done
+        exec ${pkgs.python3}/bin/python ${./facter-changes.py} "$@"
       '';
     };
 
diff --git a/nixos/modules/hardware/facter/facter-changes.py b/nixos/modules/hardware/facter/facter-changes.py
new file mode 100644
index 000000000000..c747548d7502
--- /dev/null
+++ b/nixos/modules/hardware/facter/facter-changes.py
@@ -0,0 +1,148 @@
+#!/usr/bin/env python3
+
+import json
+import subprocess
+import sys
+
+
+USAGE = """Usage:
+  facter-changes --flake <flake-config-ref>
+  facter-changes -F <flake-config-ref>
+  facter-changes -I nixos-config=./configuration.nix [nix-instantiate args...]
+
+Examples:
+  facter-changes --flake .#nixosConfigurations.badxps
+  facter-changes -I nixos-config=./configuration.nix
+"""
+
+FLAKE_SUFFIX = ".config.hardware.facter.debug.changes"
+
+
+def print_usage(stream) -> None:
+    stream.write(USAGE)
+
+
+def normalize_flake_target(target: str) -> str:
+    if target.endswith(FLAKE_SUFFIX):
+        return target[: -len(FLAKE_SUFFIX)]
+    return target
+
+
+def run_command(args: list[str], *, suppress_stderr: bool = False) -> str:
+    result = subprocess.run(
+        args,
+        check=True,
+        capture_output=True,
+        text=True,
+        stderr=subprocess.DEVNULL if suppress_stderr else None,
+    )
+    return result.stdout.strip()
+
+
+def try_run_command(args: list[str]) -> str | None:
+    try:
+        return run_command(args, suppress_stderr=True)
+    except subprocess.CalledProcessError:
+        return None
+
+
+def eval_flake_changes(target: str) -> dict[str, object]:
+    output = run_command(
+        ["nix", "eval", "--json", f"{target}.config.hardware.facter.changes"]
+    )
+    return json.loads(output)
+
+
+def eval_flake_value(target: str, option: str) -> str | None:
+    return try_run_command(["nix", "eval", "--json", f"{target}.config.{option}"])
+
+
+def eval_legacy_changes(legacy_args: list[str]) -> dict[str, object]:
+    output = run_command(
+        [
+            "nix-instantiate",
+            "<nixpkgs/nixos>",
+            "--eval",
+            "--strict",
+            "--json",
+            "-A",
+            "config.hardware.facter.changes",
+            *legacy_args,
+        ]
+    )
+    return json.loads(output)
+
+
+def eval_legacy_value(option: str, legacy_args: list[str]) -> str | None:
+    return try_run_command(
+        [
+            "nix-instantiate",
+            "<nixpkgs/nixos>",
+            "--eval",
+            "--strict",
+            "--json",
+            "-A",
+            f"config.{option}",
+            *legacy_args,
+        ]
+    )
+
+
+def to_json(value: object) -> str:
+    return json.dumps(value, separators=(",", ":"))
+
+
+def parse_args(argv: list[str]) -> tuple[str, str | list[str]]:
+    if not argv:
+        raise ValueError("missing arguments")
+
+    if argv[0] in ("--help", "-h"):
+        print_usage(sys.stdout)
+        raise SystemExit(0)
+
+    if argv[0] in ("--flake", "-F"):
+        if len(argv) != 2:
+            raise ValueError("flake mode expects exactly one target")
+        return ("flake", normalize_flake_target(argv[1]))
+
+    return ("legacy", argv)
+
+
+def main(argv: list[str]) -> int:
+    try:
+        mode, parsed_args = parse_args(argv)
+    except ValueError as exc:
+        sys.stderr.write(f"facter-changes: {exc}\n")
+        print_usage(sys.stderr)
+        return 1
+
+    if mode == "flake":
+        flake_target = parsed_args
+        changes = eval_flake_changes(flake_target)
+        value_loader = lambda option: eval_flake_value(flake_target, option)
+    else:
+        legacy_args = parsed_args
+        changes = eval_legacy_changes(legacy_args)
+        value_loader = lambda option: eval_legacy_value(option, legacy_args)
+
+    for option, desired_value in changes.items():
+        effective_json = value_loader(option)
+
+        if isinstance(desired_value, dict):
+            for source, source_value in desired_value.items():
+                print(f"# facter {source} = {to_json(source_value)}")
+        else:
+            print(f"# facter {option} = {to_json(desired_value)}")
+
+        if effective_json is None:
+            print(f"{option} = <unavailable>")
+        else:
+            print(f"{option} = {effective_json}")
+
+        print()
+
+    return 0
+
+
+if __name__ == "__main__":
+    raise SystemExit(main(sys.argv[1:]))
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index 0b7093c726ad..83bb7e4d7255 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -126,9 +126,9 @@ Examples:
 }
 ```
 
-With flakes:
+With flakes, pass the flake target explicitly with `--flake` or `-F`:
 ```console
-$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.changes -- .#nixosConfigurations.<hostname>
+$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.changes -- --flake .#nixosConfigurations.<hostname>
 ```
 
 Without flakes:
