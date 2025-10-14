From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] haskellPackages: run test suites when cross-compiling
Date: Tue, 14 Oct 2025 11:15:52 +0000
Message-ID: <451928.patch.900bd5968fd0@nixpkgs.nixlore.dev>
In-Reply-To: <451928@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928/commits/900bd5968fd0af578d4a42a35dc84da287c8af14
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 27508405e91d..7ecda0d0c66e 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -30,6 +30,14 @@ let
     # Many suites use Template Haskell for test discovery, including QuickCheck
     canCheck = hasBuiltinTH || canProxyTH;
 
+    # stdenv.make-derivation sets `doCheck = false` when the build platform can't directly execute the host platform
+    # which means the `checkPhase` ends up disabled for cross and we need to sneak it back in somehow
+    # TODO: avoid this workaround - add some sort of doCheckEmulated?
+    checkPhaseSidecar = doCheck: drv: anchor: lib.trim ''
+      ${anchor}
+      ${lib.optionalString (doCheck && isCross) drv.checkPhase}
+    '';
+
     iservWrapper =
       let
         buildProxy = lib.getExe' iserv-proxy.build "iserv-proxy";
@@ -836,7 +844,7 @@ lib.fix (
       ''
       + ''
         ${setupCommand} build ${buildTarget}${buildFlagsString}
-        runHook postBuild
+        ${crossSupport.checkPhaseSidecar doCheck drv "runHook postBuild"}
       '';
 
       inherit doCheck;
