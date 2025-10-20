From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] backrest: add updateScript
Date: Mon, 20 Oct 2025 08:55:04 +0000
Message-ID: <453791.patch.b39167b7003a@nixpkgs.nixlore.dev>
In-Reply-To: <453791@nixpkgs.nixlore.dev>
References: <453791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453791/commits/b39167b7003abad49417d769147fc4c32b31859a
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 56315431180a..78959de679ff 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -11,6 +11,8 @@
   stdenv,
   util-linux,
   makeBinaryWrapper,
+  nix-update-script,
+  _experimental-update-script-combinators,
 }:
 let
   pname = "backrest";
@@ -54,8 +56,13 @@ let
     '';
   });
 in
-buildGoModule {
-  inherit pname src version;
+buildGoModule (finalAttrs: {
+  inherit
+    pname
+    src
+    version
+    frontend
+    ;
 
   postPatch = ''
     sed -i -e \
@@ -73,7 +80,7 @@ buildGoModule {
 
   preBuild = ''
     mkdir -p ./webui/dist
-    cp -r ${frontend}/* ./webui/dist
+    cp -r ${finalAttrs.frontend}/* ./webui/dist
 
     go generate -skip="npm" ./...
   '';
@@ -83,6 +90,15 @@ buildGoModule {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    })
+  ];
+
   checkFlags =
     let
       skippedTests = [
@@ -122,4 +138,4 @@ buildGoModule {
     mainProgram = "backrest";
     platforms = lib.platforms.unix;
   };
-}
+})
