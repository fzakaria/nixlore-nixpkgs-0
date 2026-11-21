From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] gitea: expose frontend, add updateScript
Date: Sat, 21 Nov 2026 21:00:45 +0000
Message-ID: <591472.patch.7e100593b5dc@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/7e100593b5dc8cf94bb9a299eeed53e6eb15bb72
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
(cherry picked from commit 1c512fe7e0195c989c0cc15d290ad1f71b7259db)
---
 pkgs/by-name/gi/gitea/package.nix | 71 +++++++++++++++++--------------
 1 file changed, 38 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index 28e2b51ed3bf..c92c2013d2d2 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -17,40 +17,9 @@
   stdenv,
   sqliteSupport ? true,
   nixosTests,
+  nix-update-script,
 }:
 
-let
-  pnpm = pnpm_11;
-
-  frontend = stdenv.mkDerivation (finalAttrs: {
-    pname = "gitea-frontend";
-    inherit (gitea) src version;
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      inherit pnpm;
-      fetcherVersion = 4;
-      hash = "sha256-Q8PJfQ5RPKM1upeujKLd5msANQRj+Fjwz/Q+lqov0yI=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm
-    ];
-
-    __darwinAllowLocalNetworking = true;
-
-    buildPhase = ''
-      make frontend
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp -R public $out/
-    '';
-  });
-in
 buildGo127Module (finalAttrs: {
   pname = "gitea";
   version = "28.3.0";
@@ -93,9 +62,38 @@ buildGo127Module (finalAttrs: {
     "-X 'main.Tags=${lib.concatStringsSep " " finalAttrs.tags}'"
   ];
 
+  frontend = stdenv.mkDerivation (finalFrontendAttrs: {
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) src version;
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalFrontendAttrs) pname version src;
+      pnpm = pnpm_11;
+      fetcherVersion = 4;
+      hash = "sha256-Q8PJfQ5RPKM1upeujKLd5msANQRj+Fjwz/Q+lqov0yI=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_11
+    ];
+
+    __darwinAllowLocalNetworking = true;
+
+    buildPhase = ''
+      make frontend
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -R public $out/
+    '';
+  });
+
   postInstall = ''
     mkdir $data
-    ln -s ${frontend}/public $data/public
+    ln -s ${finalAttrs.frontend}/public $data/public
     cp -R ./{templates,options} $data
     mkdir -p $out
     cp -R ./options/locale $out/locale
@@ -119,6 +117,13 @@ buildGo127Module (finalAttrs: {
         (compressDrvWeb gitea.data { });
 
     tests = nixosTests.gitea;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
   };
 
   meta = {
