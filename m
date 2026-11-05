From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] pnpm_12: fix bin shims in the darwin sandbox
Date: Thu, 05 Nov 2026 18:53:13 +0000
Message-ID: <583739.patch.53dda402a957@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/53dda402a95799d6cd2266bd157d70761892cbf5
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash 3.2 that macOS ships as /bin/sh answers `command -p -v` from
PATH, so the shim's run_helper finds the Nix-provided sed there and then
runs `command -p sed`, which resolves to /usr/bin/sed. The darwin sandbox
denies access to it, so every node_modules/.bin shim fails with
"sed: command not found".

Check /usr/bin and /bin directly instead, so a helper the sandbox hides
falls back to the (node_modules-filtered) PATH.

https://github.com/pnpm/pnpm/issues/17750

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../tools/pnpm/12-shim-darwin-sandbox.patch     | 17 +++++++++++++++++
 pkgs/development/tools/pnpm/default.nix         |  6 ++++++
 pkgs/development/tools/pnpm/generic-rust.nix    |  8 +++++++-
 3 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/pnpm/12-shim-darwin-sandbox.patch

diff --git a/pkgs/development/tools/pnpm/12-shim-darwin-sandbox.patch b/pkgs/development/tools/pnpm/12-shim-darwin-sandbox.patch
new file mode 100644
index 000000000000..a499b0f24662
--- /dev/null
+++ b/pkgs/development/tools/pnpm/12-shim-darwin-sandbox.patch
@@ -0,0 +1,17 @@
+--- a/pnpm/crates/cmd-shim/src/shim/sh.rs
++++ b/pnpm/crates/cmd-shim/src/shim/sh.rs
+@@ -265,9 +265,12 @@
+ # An empty PATH searches the current directory.
+ PATH=${helper_path:-/}
+ # A helper comes from PATH only when the default path lacks it and PATH has it.
+-# The bash 3.2 that macOS ships as sh answers `command -p -v` from PATH.
++# The bash 3.2 that macOS ships as sh answers `command -p -v` from PATH, so the
++# default path is checked by hand: /usr/bin and /bin are on every system's
++# default path. A helper the shell cannot reach there, as in the macOS Nix
++# build sandbox, counts as missing.
+ run_helper() {
+-  if command -p -v "$1" >/dev/null 2>&1 || ! command -v "$1" >/dev/null 2>&1; then command -p "$@"; else command "$@"; fi
++  if [ -x "/usr/bin/$1" ] || [ -x "/bin/$1" ] || ! command -v "$1" >/dev/null 2>&1; then command -p "$@"; else command "$@"; fi
+ }
+ link="$0"
+ # `${link%/*}` needs a separator to strip. A bare name came from a PATH lookup
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 44f8745a0591..3557c004a893 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -56,6 +56,12 @@ let
       version = "12.18.0";
       srcHash = "sha256-4mN9hcQVZcOU8A7pU4FTRR+m6U1NJHKSs/AY+drZD3w=";
       cargoHash = "sha256-zz3ypFc8XRkxeZf7x+cMXuMMdm9GGgFeilDE/4mh5D0=";
+      patches = [
+        # macOS bash 3.2 answers `command -p -v` from PATH, so bin shims run
+        # `command -p sed`, which the darwin sandbox denies.
+        # https://github.com/pnpm/pnpm/issues/17750
+        ./12-shim-darwin-sandbox.patch
+      ];
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index e37120ade7af..2913d5a35b73 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -14,6 +14,7 @@
   srcHash,
   cargoHash,
   cargoPatches ? [ ],
+  patches ? [ ],
   knownVulnerabilities ? [ ],
 }:
 let
@@ -21,7 +22,12 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pnpm";
-  inherit version cargoHash cargoPatches;
+  inherit
+    version
+    cargoHash
+    cargoPatches
+    patches
+    ;
 
   src = fetchFromGitHub {
     owner = "pnpm";
