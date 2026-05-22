From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fetchurl/boot: inherit builtins to global scope
Date: Fri, 22 May 2026 04:39:23 +0000
Message-ID: <522909.patch.3d6d604a74c7@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/3d6d604a74c7503a9085e4a0662af3b9168b0b80
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index a3e487958421..e6c72eccdb31 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -1,5 +1,11 @@
 let
   mirrors = import ./mirrors.nix;
+  inherit (builtins)
+    elemAt
+    head
+    isString
+    match
+    ;
 in
 
 {
@@ -15,13 +21,13 @@ let
       let
         u = rewriteURL url;
       in
-      if builtins.isString u then
+      if isString u then
         u
       else
         throw "rewriteURL deleted the only URL passed to fetchurlBoot (was ${url})";
 in
 {
-  url ? builtins.head urls,
+  url ? head urls,
   urls ? [ ],
   sha256 ? "",
   hash ? "",
@@ -45,7 +51,7 @@ import <nix/fetchurl.nix> {
     # supports only one URI, use the first listed mirror.
     let
       url_ = handleUrl url;
-      m = builtins.match "mirror://([a-z]+)/(.*)" url_;
+      m = match "mirror://([a-z]+)/(.*)" url_;
     in
-    if m == null then url_ else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);
+    if m == null then url_ else head (mirrors.${elemAt m 0}) + (elemAt m 1);
 }
