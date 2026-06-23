From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] libaio: pull src from codeberg
Date: Tue, 23 Jun 2026 11:46:13 +0000
Message-ID: <534560.patch.5b23ab141742@nixpkgs.nixlore.dev>
In-Reply-To: <534560@nixpkgs.nixlore.dev>
References: <534560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534560/commits/5b23ab1417428a453e539b5c2135cec6488c16ac
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lore.kernel.org/distributions/ajH6hjJ9X6PcLET3@thunder.hadrons.org/T/#u
---
 pkgs/by-name/li/libaio/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libaio/package.nix b/pkgs/by-name/li/libaio/package.nix
index 35de54c0d9da..d803c65219e9 100644
--- a/pkgs/by-name/li/libaio/package.nix
+++ b/pkgs/by-name/li/libaio/package.nix
@@ -1,16 +1,18 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromCodeberg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   version = "0.3.113";
   pname = "libaio";
 
-  src = fetchurl {
-    url = "https://pagure.io/libaio/archive/libaio-${finalAttrs.version}/libaio-libaio-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-cWxwWXAyRzROsGa1TsvDyiE08BAzBxkubCt9q1+VKKs=";
+  src = fetchFromCodeberg {
+    owner = "jmoyer";
+    repo = "libaio";
+    tag = "libaio-${finalAttrs.version}";
+    hash = "sha256-8TofYbwsnenv5GuC6FjkUt9rBTULEb5nhknuxr2ckQg=";
   };
 
   postPatch = ''
@@ -33,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library for asynchronous I/O in Linux";
     homepage = "https://lse.sourceforge.net/io/aio.html";
+    downloadPage = "https://codeberg.org/jmoyer/libaio";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;
     maintainers = [ ];
