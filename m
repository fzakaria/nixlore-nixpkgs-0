From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: 2.0.0 -> 2.0.1, gradient-cli: 2.0.0 -> 2.0.1
Date: Wed, 21 Oct 2026 10:04:53 +0000
Message-ID: <576763.patch.662eaa87367b@nixpkgs.nixlore.dev>
In-Reply-To: <576763@nixpkgs.nixlore.dev>
References: <576763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576763/commits/662eaa87367b0430ee73be0c0db87082d7ca36e3
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-cli/package.nix |  5 ++---
 pkgs/by-name/gr/gradient/frontend.nix    |  2 +-
 pkgs/by-name/gr/gradient/nix.nix         |  1 +
 pkgs/by-name/gr/gradient/package.nix     | 28 +++++++++++++++++++-----
 4 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index e60a42d483ca..18908f34d60c 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-Q0sUI1uQ0zmra9s6u1lRFgDNaF9w+6Es2fQffMvh6+A=";
+  cargoHash = "sha256-idzEyxElozYDcAqrvY/AqCBMMTz/a1DN21SyTyHDqTc=";
 
   buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
 
@@ -41,8 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
-  # The builder's stdout is a terminal, so plain output gets colored.
-  checkFlags = [ "--skip=output::tests::a_piped_run_stays_plain" ];
+  __darwinAllowLocalNetworking = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gradient \
diff --git a/pkgs/by-name/gr/gradient/frontend.nix b/pkgs/by-name/gr/gradient/frontend.nix
index 55a2e9d5a53e..cb384ffc72da 100644
--- a/pkgs/by-name/gr/gradient/frontend.nix
+++ b/pkgs/by-name/gr/gradient/frontend.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     fetcherVersion = 4;
-    hash = "sha256-MWtrbUDTWhPfJ8Uu7SjG4shg3mLPTIOfmywYiygPsFU=";
+    hash = "sha256-DGMN9LXsEmPoZzw5PsIG+YTkDzlHu76f4bfm4SGeTAw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gr/gradient/nix.nix b/pkgs/by-name/gr/gradient/nix.nix
index 79c6f57aad57..a089a1a8e6bf 100644
--- a/pkgs/by-name/gr/gradient/nix.nix
+++ b/pkgs/by-name/gr/gradient/nix.nix
@@ -23,6 +23,7 @@ let
     "0020-perf-libexpr-replay-a-failed-realisation-instead-of-building-it-again.patch"
     "0021-feat-libexpr-let-the-embedder-realise-import-from-derivation.patch"
     "0022-fix-eval-cache-evaluate-a-failed-attribute-again-ins.patch"
+    "0023-libexpr-feat-let-the-embedder-fetch.patch"
   ];
 in
 ((nixVersions.nixComponents_2_35.appendPatches patches).overrideScope (
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index cb6435c39c39..92aeb6240872 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -7,6 +7,8 @@
   libssh2,
   openssl,
   pkg-config,
+  postgresql_18,
+  postgresqlTestHook,
   rustPlatform,
   sqlite,
   xz,
@@ -15,19 +17,25 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gradient";
-  version = "2.0.0";
+  version = "2.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wavelens";
     repo = "gradient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Irz/EXv7qOqXkvNnaxvninWljRX6nM95YN/x6uIudX8=";
+    hash = "sha256-hgvTiyB9lqI3FNy6x++YbZhKpYFfHVEpHJQHRGlBiOA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  cargoHash = "sha256-new/QW/N6CCRbM48lrpHDNLk8sGjRAKFN6x5AL/3qKY=";
+  cargoHash = "sha256-3ZVd3dvj3mhPpt2/AGRvk9hs8pjgRn0K2v5F6jGKz2g=";
+
+  # https://github.com/wavelens/gradient/pull/865
+  postPatch = ''
+    substituteInPlace gradient-proto/src/lib.rs \
+      --replace-fail "pub mod handler;" $'#![recursion_limit = "256"]\n\npub mod handler;'
+  '';
 
   nativeBuildInputs = [
     pkg-config
@@ -54,9 +62,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   useNextest = true;
   checkFeatures = [ "gradient-daemon/mock" ];
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    postgresql_18
+    postgresqlTestHook
+  ];
+
+  postgresqlTestUserOptions = "LOGIN CREATEDB";
+  postgresqlExtraSettings = ''
+    fsync = off
+    max_connections = 500
+  '';
 
-  # These tests need a store fixture built from hello's `.drv` closure.
+  # These tests need additional setup
   cargoTestFlags = [
     "--filterset"
     "not (${
