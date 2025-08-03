From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] wails: 2.10.1 -> 2.10.2
Date: Sun, 03 Aug 2025 14:39:56 +0000
Message-ID: <430657.patch.f10af02b73bc@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/f10af02b73bc5422926b5cc86efa559a449b08c2
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index 674281f43885..1a0e02472408 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -8,25 +8,26 @@
   go,
   nodejs,
   zlib,
+  nix-update-script,
   # Linux specific dependencies
   gtk3,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
 }:
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.10.1";
+  version = "2.10.2";
 
   src =
     fetchFromGitHub {
       owner = "wailsapp";
       repo = "wails";
       tag = "v${version}";
-      hash = "sha256-PLlr2iBvYwJBvozQGvM68Xp3ts7Pt75hGhNZmMhNqbI=";
+      hash = "sha256-b0ns2cXlUT5tPbVEOzQGftxoUqGEDuzj+2KDxNnfs4c=";
     }
     + "/v2";
 
-  vendorHash = "sha256-7f7QJv2PM7/CG30bWSDP4+wuhi5Aa9rXT5voHm+QivE=";
+  vendorHash = "sha256-u1NoAHxBSzw44W3l5MzMxMUjgrfM9EDkKwR4GAPQBVE=";
 
   proxyVendor = true;
 
@@ -52,7 +53,7 @@ buildGoModule rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
-    webkitgtk_4_0
+    webkitgtk_4_1
   ];
 
   ldflags = [
@@ -75,7 +76,7 @@ buildGoModule rec {
         lib.makeLibraryPath (
           lib.optionals stdenv.hostPlatform.isLinux [
             gtk3
-            webkitgtk_4_0
+            webkitgtk_4_1
           ]
         )
       }" \
@@ -83,11 +84,13 @@ buildGoModule rec {
       --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Build applications using Go + HTML + CSS + JS";
+    description = "Build desktop applications using Go & Web Technologies";
     homepage = "https://wails.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ thtrf ];
     mainProgram = "wails";
     platforms = lib.platforms.unix;
   };
