From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Mon, 08 Sep 2025 11:00:03 +0000
Message-ID: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
In-Reply-To: <441173@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173/commits/16e2b5296ccafc0d178d25ae298beee54314f9a4
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix | 70 ++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index b8424c75b3bf..3caebe57ff07 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -6,6 +6,11 @@
   versionCheckHook,
   nushell,
   runCommand,
+  rustPlatform,
+  cargo,
+  cargo-edit,
+  jq,
+  semver-tool,
 }:
 
 lib.makeScope newScope (
@@ -15,6 +20,69 @@ lib.makeScope newScope (
     (
       _n: p:
       let
+        withNushellVersionAutoPatch = p.overrideAttrs (
+          final: prev: {
+            cargoDeps =
+              (rustPlatform.fetchCargoVendor ({
+                inherit (prev) src;
+                name = "${prev.pname}-${prev.version}";
+                hash = prev.cargoHash;
+                nativeBuildInputs = [
+                  cargo
+                  cargo-edit
+                  jq
+                  semver-tool
+                ];
+
+                postPatch = ''
+                  root_cargo_toml="$(cargo locate-project --workspace --message-format=plain)"
+                  root_cargo_dir="$(dirname "$root_cargo_toml")"
+
+                  is_compatible() {
+                    local name="$1" want="$2"
+                    [ -f "$root_cargo_dir/Cargo.lock" ] || return 1
+
+                    local locked="$(
+                      cargo metadata --format-version=1 | \
+                      jq -r '.packages[] | select(.name=="$name") | .version'
+                    )" || return 1
+                    [ -z "$locked" ] && return 1
+
+                    case "$(semver diff "$want" "$locked")" in
+                      major) return 1 ;;
+                      minor) return 1 ;;
+                      *) return 0 ;;
+                    esac
+                  }
+
+                  if is_compatible nu-plugin "${nushell.version}"; then
+                    echo "nu-plugin is compatible, no patching needed"
+                  else
+                    cargo upgrade -p nu-plugin@${nushell.version} -p nu-protocol@${nushell.version}
+                    cargo generate-lockfile
+                    export NUSHELL_VERSION_UPGRADED=1
+                  fi
+                '';
+
+                postBuild = ''
+                  if ! [ -z "''${NUSHELL_VERSION_UPGRADED}" ]; then
+                    cp Cargo.toml $out/Cargo.toml
+                  fi
+                '';
+              })).overrideAttrs
+                (old: {
+                  buildCommand = old.buildCommand + ''
+                    cp $vendorStaging/Cargo.toml $out/Cargo.toml || true
+                  '';
+                });
+
+            postPatch = ''
+              cp ${final.cargoDeps}/Cargo.lock ./Cargo.lock
+              cp ${final.cargoDeps}/Cargo.toml ./Cargo.toml || true
+            '';
+          }
+        );
+
         # add two checks:
         # - `versionCheckhook`, checks wether it's a binary that is able to
         #   display its own version
@@ -22,7 +90,7 @@ lib.makeScope newScope (
         #   to detect incompatibilities (plugins are compiled for very specific
         #   versions of nushell). If this fails, either update the plugin or mark
         #   as broken.
-        withChecks = p.overrideAttrs (
+        withChecks = withNushellVersionAutoPatch.overrideAttrs (
           final: _prev: {
             doInstallCheck = true;
             nativeInstallCheckInputs = [ versionCheckHook ];
