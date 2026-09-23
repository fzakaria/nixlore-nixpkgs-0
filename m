From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: generate binary platform lists
Date: Wed, 23 Sep 2026 23:58:46 +0000
Message-ID: <566361.patch.955bd5f6a5c2@nixpkgs.nixlore.dev>
In-Reply-To: <566361@nixpkgs.nixlore.dev>
References: <566361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566361/commits/955bd5f6a5c2321ed664a0b477605af7ae7c96d5
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate binary.nix platform lists from rustc metadata with platforms.sh. Canonicalize inferred Rust targets and provide defaults for underspecified Nix systems so rustcTargetSpec resolves to a built-in target.

Assisted-by: OpenAI Codex (GPT-5)
---
 lib/systems/default.nix                       | 25 +++++-
 lib/tests/systems.nix                         | 30 +++++++
 pkgs/development/compilers/rust/binary.nix    | 52 ++---------
 .../development/compilers/rust/platforms.json | 51 +++++++++++
 pkgs/development/compilers/rust/platforms.sh  | 87 +++++++++++++++++++
 5 files changed, 197 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/compilers/rust/platforms.json
 create mode 100755 pkgs/development/compilers/rust/platforms.sh

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 2bd3f8927277..f4dd2c309079 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -29,6 +29,26 @@ let
   architectures = import ./architectures.nix { inherit lib; };
   rustc-target-env = import ./rustc-target-env.nix;
 
+  # Nix and Rust use different canonical names for this target.
+  rustcTargetNamingMismatches = {
+    "x86_64-solaris"."x86_64-unknown-solaris" = "x86_64-pc-solaris";
+  };
+
+  # These Nix system doubles omit an ABI or ISA. Pick a supported default;
+  # callers can set rust.rustcTarget when they need a different target.
+  rustcTargetDefaults = {
+    "armv6l-netbsd"."arm-unknown-netbsd" = "armv6-unknown-netbsd-eabihf";
+    "armv7l-netbsd"."armv7-unknown-netbsd" = "armv7-unknown-netbsd-eabihf";
+    "mips64-linux"."mips64-unknown-linux-gnu" = "mips64-unknown-linux-gnuabi64";
+    "mips64el-linux"."mips64el-unknown-linux-gnu" = "mips64el-unknown-linux-gnuabi64";
+    "riscv32-none" = {
+      "riscv32gc-unknown-none" = "riscv32imac-unknown-none-elf";
+      "riscv32gc-unknown-none-elf" = "riscv32imac-unknown-none-elf";
+    };
+  };
+
+  rustcTargetOverrides = lib.recursiveUpdate rustcTargetNamingMismatches rustcTargetDefaults;
+
   /**
     Elaborated systems contain functions, which means that they don't satisfy
     `==` for a lack of reflexivity.
@@ -551,14 +571,15 @@ let
                   "${cpu_}-wasip1"
                 else
                   "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi_}"}";
+              canonical = rustcTargetOverrides.${final.system}.${inferred} or inferred;
             in
             # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
             args.rust.rustcTargetSpec or args.rustc.config or (
               if rust ? platform then
                 # TODO: This breaks cc-rs and thus std support, so maybe remove support?
-                builtins.toFile (rust.rustcTarget or inferred + ".json") (toJSON rust.platform)
+                builtins.toFile (rust.rustcTarget or canonical + ".json") (toJSON rust.platform)
               else
-                args.rust.rustcTarget or inferred
+                args.rust.rustcTarget or canonical
             );
 
           # Do not use rustcTarget. Use rustcTargetSpec or cargoShortTarget.
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index a27861b09253..e96a3f0dbc20 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -280,6 +280,36 @@ lib.runTests (
         }).parsed.cpu.arch;
       expected = "i686";
     };
+    test_rustc_target_canonicalization = {
+      expr = lib.mapAttrs (_: system: (lib.systems.elaborate system).rust.rustcTargetSpec) {
+        armv6l-netbsd = "armv6l-netbsd";
+        armv7l-netbsd = "armv7l-netbsd";
+        mips64-linux = "mips64-linux";
+        mips64el-linux = "mips64el-linux";
+        riscv32-none = "riscv32-none";
+        riscv32-embedded = lib.systems.examples.riscv32-embedded;
+        x86_64-solaris = "x86_64-solaris";
+      };
+      expected = {
+        armv6l-netbsd = "armv6-unknown-netbsd-eabihf";
+        armv7l-netbsd = "armv7-unknown-netbsd-eabihf";
+        mips64-linux = "mips64-unknown-linux-gnuabi64";
+        mips64el-linux = "mips64el-unknown-linux-gnuabi64";
+        riscv32-none = "riscv32imac-unknown-none-elf";
+        riscv32-embedded = "riscv32imac-unknown-none-elf";
+        x86_64-solaris = "x86_64-pc-solaris";
+      };
+    };
+    test_rustc_target_override = {
+      expr =
+        (
+          lib.systems.elaborate {
+            system = "riscv32-none";
+            rust.rustcTarget = "riscv32i-unknown-none-elf";
+          }
+        ).rust.rustcTargetSpec;
+      expected = "riscv32i-unknown-none-elf";
+    };
     test_equals_reelaborate_overridden_platform = {
       expr =
         let
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 5dc36c54d3fb..427c2970130f 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -20,6 +20,9 @@ let
   bootstrapping = versionType == "bootstrap";
 
   installComponents = "rustc,rust-std-${platform}" + (optionalString bootstrapping ",cargo");
+
+  # Generated from ./platforms.sh.
+  rustTargetPlatforms = builtins.fromJSON (builtins.readFile ./platforms.json);
 in
 
 rec {
@@ -91,52 +94,9 @@ rec {
     setupHooks = ./setup-hook.sh;
 
     passthru = rec {
-      targetPlatformsWithHostTools = [
-        # Platforms with host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
-        "aarch64-darwin"
-        "i686-freebsd"
-        "x86_64-freebsd"
-        "x86_64-solaris"
-        "aarch64-linux"
-        "armv6l-linux"
-        "armv7l-linux"
-        "i686-linux"
-        "loongarch64-linux"
-        "powerpc-linux"
-        "powerpc64-linux"
-        "powerpc64le-linux"
-        "riscv64-linux"
-        "s390x-linux"
-        "x86_64-linux"
-        "aarch64-netbsd"
-        "armv7l-netbsd"
-        "i686-netbsd"
-        "powerpc-netbsd"
-        "x86_64-netbsd"
-        "i686-openbsd"
-        "x86_64-openbsd"
-        "i686-windows"
-        "x86_64-windows"
-      ];
-      targetPlatforms = targetPlatformsWithHostTools ++ [
-        # Platforms without host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
-        "armv5tel-linux"
-        "armv7a-linux"
-        "m68k-linux"
-        "mips-linux"
-        "mips64-linux"
-        "mipsel-linux"
-        "mips64el-linux"
-        "riscv32-linux"
-        "armv6l-netbsd"
-        "mipsel-netbsd"
-        "riscv64-netbsd"
-        "riscv32-none"
-        "x86_64-redox"
-        "wasm32-wasip1"
-      ];
+      inherit (rustTargetPlatforms) targetPlatformsWithHostTools;
+      targetPlatforms =
+        targetPlatformsWithHostTools ++ rustTargetPlatforms.targetPlatformsWithoutHostTools;
       badTargetPlatforms = [
         # Rust is currently unable to target the n32 ABI
         lib.systems.inspect.patterns.isMips64n32
diff --git a/pkgs/development/compilers/rust/platforms.json b/pkgs/development/compilers/rust/platforms.json
new file mode 100644
index 000000000000..642600efba12
--- /dev/null
+++ b/pkgs/development/compilers/rust/platforms.json
@@ -0,0 +1,51 @@
+{
+  "targetPlatformsWithHostTools": [
+    "aarch64-darwin",
+    "aarch64-freebsd",
+    "aarch64-linux",
+    "aarch64-netbsd",
+    "aarch64-windows",
+    "armv6l-linux",
+    "armv6l-netbsd",
+    "armv7a-linux",
+    "armv7l-linux",
+    "armv7l-netbsd",
+    "i686-linux",
+    "i686-netbsd",
+    "i686-openbsd",
+    "i686-windows",
+    "loongarch64-linux",
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "mipsel-netbsd",
+    "powerpc-linux",
+    "powerpc-netbsd",
+    "powerpc64-linux",
+    "powerpc64le-linux",
+    "riscv64-linux",
+    "riscv64-netbsd",
+    "s390x-linux",
+    "x86_64-freebsd",
+    "x86_64-linux",
+    "x86_64-netbsd",
+    "x86_64-openbsd",
+    "x86_64-solaris",
+    "x86_64-windows"
+  ],
+  "targetPlatformsWithoutHostTools": [
+    "aarch64-none",
+    "aarch64-uefi",
+    "armv5tel-linux",
+    "i686-freebsd",
+    "m68k-linux",
+    "riscv32-linux",
+    "riscv32-none",
+    "wasm32-wasip1",
+    "x86_64-cygwin",
+    "x86_64-none",
+    "x86_64-redox",
+    "x86_64-uefi"
+  ]
+}
diff --git a/pkgs/development/compilers/rust/platforms.sh b/pkgs/development/compilers/rust/platforms.sh
new file mode 100755
index 000000000000..c0580e34a155
--- /dev/null
+++ b/pkgs/development/compilers/rust/platforms.sh
@@ -0,0 +1,87 @@
+#!/usr/bin/env nix
+#! nix shell --impure --expr ``
+#! nix with import ../../../.. { };
+#! nix [
+#! nix   bash
+#! nix   jq
+#! nix   rust.packages.prebuilt.rustc-unwrapped
+#! nix ]
+#! nix ``
+#! nix --command bash
+set -euo pipefail
+
+script=$(readlink -f "${BASH_SOURCE[0]}")
+repo_root=$(git -C "$(dirname "$script")" rev-parse --show-toplevel)
+
+cd "$repo_root"
+
+tmpdir=$(mktemp -d)
+trap 'rm -rf "$tmpdir"' EXIT
+
+rust_targets="$tmpdir/rust-targets.json"
+nix_platforms="$tmpdir/nix-platforms.json"
+supported_platforms="$tmpdir/supported-platforms.json"
+generated_platforms="$tmpdir/platforms.json"
+platforms_json="pkgs/development/compilers/rust/platforms.json"
+
+RUSTC_BOOTSTRAP=1 rustc -Z unstable-options \
+    --print all-target-specs-json > "$rust_targets"
+
+nix eval --json --impure --expr '
+  let
+    lib = import ./lib;
+  in
+  map (
+    system:
+    let
+      platform = lib.systems.elaborate system;
+    in
+    {
+      inherit system;
+      rustcTargetSpec = platform.rust.rustcTargetSpec;
+    }
+  ) lib.systems.doubles.all
+' > "$nix_platforms"
+
+jq --slurpfile targets "$rust_targets" '
+  [
+    .[] as $platform
+    | select($targets[0] | has($platform.rustcTargetSpec))
+    | $platform + {
+        metadata: $targets[0][$platform.rustcTargetSpec].metadata
+      }
+    | select(.metadata.tier != null)
+  ]
+  | sort_by(.system)
+' "$nix_platforms" > "$supported_platforms"
+
+missing_platforms=$(
+    jq -r --slurpfile targets "$rust_targets" '
+      .[] as $platform
+      | select(($targets[0] | has($platform.rustcTargetSpec)) | not)
+      | "  \($platform.system) -> \($platform.rustcTargetSpec)"
+    ' "$nix_platforms"
+)
+
+if [[ -n $missing_platforms ]]; then
+    printf '%s\n%s\n' \
+        "Skipping Nix platforms without matching built-in Rust targets:" \
+        "$missing_platforms" >&2
+fi
+
+jq '
+  {
+    targetPlatformsWithHostTools: [
+      .[]
+      | select(.metadata.host_tools == true)
+      | .system
+    ],
+    targetPlatformsWithoutHostTools: [
+      .[]
+      | select(.metadata.host_tools != true)
+      | .system
+    ]
+  }
+' "$supported_platforms" > "$generated_platforms"
+
+mv "$generated_platforms" "$platforms_json"
