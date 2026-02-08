From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] alist: migrate to finalAttrs
Date: Sun, 08 Feb 2026 01:31:00 +0000
Message-ID: <488163.patch.89256cd0d62f@nixpkgs.nixlore.dev>
In-Reply-To: <488163@nixpkgs.nixlore.dev>
References: <488163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488163/commits/89256cd0d62f26b6a9535f092bc5c4c3b51b08b9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab355865214c9ad50f0935ae8b9a48d816344cb3)
---
 pkgs/by-name/al/alist/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 8b599e5634dc..9909f29700f3 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -9,15 +9,14 @@
   versionCheckHook,
   callPackage,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "alist";
   version = "3.54.0";
-  webVersion = "3.53.0";
 
   src = fetchFromGitHub {
     owner = "AlistGo";
     repo = "alist";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WHQbUIIGcmgEtI5MzfPs+nwAxIsDtm/M5pLXNfcjTb0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
@@ -30,10 +29,6 @@ buildGoModule rec {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  web = fetchzip {
-    url = "https://github.com/AlistGo/alist-web/releases/download/${webVersion}/dist.tar.gz";
-    hash = "sha256-kBAlvykCq7YLbSdSYag1sAds7bNp7C0gq/lo2CXIiyo=";
-  };
 
   proxyVendor = true;
   vendorHash = "sha256-aRnS3LLG25FK1ELKd7K1e5aGLmKnQ7w/3QVe4P9RRLI=";
@@ -46,13 +41,13 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X \"github.com/alist-org/alist/v3/internal/conf.GitAuthor=Xhofe <i@nn.ci>\""
-    "-X github.com/alist-org/alist/v3/internal/conf.Version=${version}"
-    "-X github.com/alist-org/alist/v3/internal/conf.WebVersion=${webVersion}"
+    "-X github.com/alist-org/alist/v3/internal/conf.Version=${finalAttrs.version}"
+    "-X github.com/alist-org/alist/v3/internal/conf.WebVersion=${finalAttrs.passthru.webVersion}"
   ];
 
   preConfigure = ''
     rm -rf public/dist
-    cp -r ${web} public/dist
+    cp -r ${finalAttrs.passthru.web} public/dist
   '';
 
   preBuild = ''
@@ -92,12 +87,17 @@ buildGoModule rec {
 
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
+    webVersion = "3.53.0";
+    web = fetchzip {
+      url = "https://github.com/AlistGo/alist-web/releases/download/${finalAttrs.passthru.webVersion}/dist.tar.gz";
+      hash = "sha256-kBAlvykCq7YLbSdSYag1sAds7bNp7C0gq/lo2CXIiyo=";
+    };
   };
 
   meta = {
     description = "File list/WebDAV program that supports multiple storages";
     homepage = "https://github.com/alist-org/alist";
-    changelog = "https://github.com/alist-org/alist/releases/tag/v${version}";
+    changelog = "https://github.com/alist-org/alist/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       agpl3Only
       # alist-web
@@ -115,4 +115,4 @@ buildGoModule rec {
     ];
     mainProgram = "alist";
   };
-}
+})
