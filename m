From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] matrix-authentication-service: use system aws-lc
Date: Sun, 01 Nov 2026 15:25:16 +0000
Message-ID: <581804.patch.8cf20d2c6cb0@nixpkgs.nixlore.dev>
In-Reply-To: <581804@nixpkgs.nixlore.dev>
References: <581804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581804/commits/8cf20d2c6cb0336de60cae72bc5ef0ac7f9e592d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-authentication-service/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 25e98d0a9c9c..4462c3de90d8 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   sqlite,
   zstd,
+  aws-lc,
   stdenv,
   open-policy-agent,
   cctools,
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     sqlite
     zstd
+    aws-lc
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -87,19 +89,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail ./share/policy.wasm "$out/share/$pname/policy.wasm"
   '';
 
-  preBuild =
-    let
-      buildTarget = stdenv.buildPlatform.rust.rustcTarget;
-      buildTargetUnderscore = lib.replaceString "-" "_" buildTarget;
-    in
-    ''
-      make -C policies
-      (cd "$pnpmRoot" && npm run build)
-
-      # Fix aws-lc-sys cross-compilation
-      export CC_${buildTargetUnderscore}=$CC_FOR_BUILD
-      export CXX_${buildTargetUnderscore}=$CXX_FOR_BUILD
-    '';
+  preBuild = ''
+    make -C policies
+    (cd "$pnpmRoot" && npm run build)
+  '';
 
   # Adapted from https://github.com/element-hq/matrix-authentication-service/blob/v0.20.0/.github/workflows/build.yaml#L75-L84
   postInstall = ''
