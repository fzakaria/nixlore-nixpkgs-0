From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davfs2: switch to new repo url
Date: Sun, 01 Nov 2026 09:53:03 +0000
Message-ID: <581694.patch.41002da438ca@nixpkgs.nixlore.dev>
In-Reply-To: <581694@nixpkgs.nixlore.dev>
References: <581694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581694/commits/41002da438ca3888eb2f516af89af77229f82ebe
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://savannah.nongnu.org/news/?id=10692.
---
 pkgs/by-name/da/davfs2/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/davfs2/package.nix b/pkgs/by-name/da/davfs2/package.nix
index 717e69590c66..aca0aef84ebb 100644
--- a/pkgs/by-name/da/davfs2/package.nix
+++ b/pkgs/by-name/da/davfs2/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook269,
   neon,
+  po4a,
   procps,
   replaceVars,
   zlib,
@@ -14,13 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "davfs2";
   version = "1.7.3";
 
-  src = fetchurl {
-    url = "mirror://savannah/davfs2/davfs2-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-pTaBYetQVWUdfl6BgMFgbaleeMlBtruKkobfeSPPy6k=";
+  src = fetchFromGitHub {
+    owner = "alisarctl";
+    repo = "davfs2";
+    tag = "rel-${lib.replaceString "." "-" finalAttrs.version}";
+    hash = "sha256-ZKHqrQwaCByMA3msOe+V6+0SWIMF64GW3SGlp9HfYyk=";
   };
 
   nativeBuildInputs = [
     autoreconfHook269
+    po4a
   ];
 
   buildInputs = [
@@ -43,8 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-neon=${lib.getLib neon}"
   ];
 
+  postConfigure = ''
+    (cd man && po4a po4a.conf)
+  '';
+
   meta = {
-    homepage = "https://savannah.nongnu.org/projects/davfs2";
+    homepage = "https://github.com/alisarctl/davfs2";
     description = "Mount WebDAV shares like a typical filesystem";
     license = lib.licenses.gpl3Plus;
 
