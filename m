From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashunit: update 0.40.0 -> 0.44.0
Date: Wed, 29 Jul 2026 14:11:45 +0000
Message-ID: <547099.patch.f3e101e05151@nixpkgs.nixlore.dev>
In-Reply-To: <547099@nixpkgs.nixlore.dev>
References: <547099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547099/commits/f3e101e05151c9f671c12914e69692823aa532da
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashunit/package.nix | 36 +++++++++++++++-------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
index 70cf5986acd0..56f3dec60107 100644
--- a/pkgs/by-name/ba/bashunit/package.nix
+++ b/pkgs/by-name/ba/bashunit/package.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
-  bash,
+  bashInteractive,
   bc,
   gitMinimal,
   gnugrep,
@@ -17,27 +17,32 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bashunit";
-  version = "0.40.0";
+  version = "0.44.0";
 
   src = fetchFromGitHub {
     owner = "TypedDevs";
     repo = "bashunit";
     tag = finalAttrs.version;
-    hash = "sha256-7KH0zcoRPbY56h8FtJ0WbCqM2dSn/bklAPIthnktkpI=";
+    hash = "sha256-5GsSJKgMxzy4tAMtecwF1aopDsXOsOT0KTykHuTGHm4=";
     forceFetchGit = true; # needed to include the tests directory for the check phase
   };
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postConfigure = ''
-    patchShebangs tests build.sh bashunit
-    substituteInPlace Makefile \
-      --replace-fail "SHELL=/bin/bash" "SHELL=${lib.getExe bash}"
+  postPatch = ''
+    patchShebangs bashunit build.sh tests
+    # Tests emit scripts with #!/usr/bin/env bash at runtime; patch the literals
+    substituteInPlace tests/unit/build_test.sh \
+      --replace-fail "#!/usr/bin/env bash" "#!${lib.getExe bashInteractive}"
   '';
 
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    bashInteractive # needed for compgen in checkPhase
+  ];
+
   buildPhase = ''
     runHook preBuild
     ./build.sh
+    patchShebangs bin/bashunit
     runHook postBuild
   '';
 
@@ -54,16 +59,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     jq
     which
   ];
+
   checkPhase = ''
     runHook preCheck
-    patchShebangs bin/bashunit
-  ''
-  # Disabling a failing test on Darwin platforms only
-  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-    rm tests/unit/console_results_test.sh
-  ''
-  + ''
-    make test
+    make test/parallel
     runHook postCheck
   '';
 
@@ -82,9 +81,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
+
   doInstallCheck = true;
+
   versionCheckKeepEnvironment = [
     "HOME"
+    "PATH"
   ];
 
   passthru.updateScript = nix-update-script { };
