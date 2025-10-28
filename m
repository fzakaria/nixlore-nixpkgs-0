From: "Kai Giokas" <kai@giok.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: Remove custom checkPhase
Date: Tue, 28 Oct 2025 22:02:33 +0000
Message-ID: <456595.patch.8400fa265fee@nixpkgs.nixlore.dev>
In-Reply-To: <456595@nixpkgs.nixlore.dev>
References: <456595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456595/commits/8400fa265fee6479e3aab9d2f0dfdfcbba12bf7c
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `NUSHELL_CARGO_PROFILE` variable so the checkPhase actually
passes. Nushell uses this variable in the `build.rs` file to create the
plugins. Without this variable it will build the normal `dev` profile
ones, but since `release` is the default profile here, it needs to be set
explicitly.
---
 pkgs/shells/nushell/default.nix | 45 +++++++++++++--------------------
 1 file changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index d1b5547e59ab..1b3dde475efe 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -17,18 +17,14 @@
   nushell,
   nix-update-script,
   curlMinimal,
-}:
+  ...
+}@args:
 
 let
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
   version = "0.108.0";
-in
-rustPlatform.buildRustPackage {
-  pname = "nushell";
-  inherit version;
-
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
@@ -36,6 +32,11 @@ rustPlatform.buildRustPackage {
     hash = "sha256-8OMTscMObV+IOSgOoTSzJvZTz6q/l2AjrOb9y3p2tZY=";
   };
 
+in
+rustPlatform.buildRustPackage {
+  pname = "nushell";
+  inherit version src;
+
   cargoHash = "sha256-M2wkhhaS3bVhwaa3O0CUK5hL757qFObr7EDtBFXXwxg=";
 
   nativeBuildInputs = [
@@ -58,30 +59,18 @@ rustPlatform.buildRustPackage {
   buildFeatures = additionalFeatures [ ];
 
   preCheck = ''
-    export NU_TEST_LOCALE_OVERRIDE="en_US.UTF-8"
+    export HOME=$(mktemp -d)
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    (
-      # The skipped tests all fail in the sandbox because in the nushell test playground,
-      # the tmp $HOME is not set, so nu falls back to looking up the passwd dir of the build
-      # user (/var/empty). The assertions however do respect the set $HOME.
-      set -x
-      HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
-        --test-threads=$NIX_BUILD_CORES \
-        --skip=repl::test_config_path::test_default_config_path \
-        --skip=repl::test_config_path::test_xdg_config_bad \
-        --skip=repl::test_config_path::test_xdg_config_empty ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-          \
-                  --skip=plugins::config::some \
-                  --skip=plugins::stress_internals::test_exit_early_local_socket \
-                  --skip=plugins::stress_internals::test_failing_local_socket_fallback \
-                  --skip=plugins::stress_internals::test_local_socket
-        ''}
-    )
-    runHook postCheck
-  '';
+  NU_TEST_LOCALE_OVERRIDE = "en_US.UTF-8";
+  # Set the correct profile to use during the `build.rs` stage of `checkPhase`
+  NUSHELL_CARGO_PROFILE = args.checkType or "release";
+  # These check flags can be removed in 0.109.0 (nushell/nushell#16914)
+  checkFlags = [
+    "--skip=repl::test_config_path::test_default_config_path"
+    "--skip=repl::test_config_path::test_xdg_config_bad"
+    "--skip=repl::test_config_path::test_xdg_config_empty"
+  ];
 
   checkInputs =
     lib.optionals stdenv.hostPlatform.isDarwin [ curlMinimal ]
