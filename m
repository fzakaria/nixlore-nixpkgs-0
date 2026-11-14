From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xedit: fix XAPPLRESDIR and configureflags
Date: Sat, 14 Nov 2026 10:43:32 +0000
Message-ID: <588065.patch.a35cbd279c4b@nixpkgs.nixlore.dev>
In-Reply-To: <588065@nixpkgs.nixlore.dev>
References: <588065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588065/commits/a35cbd279c4b91b0814286ca45037c6a7deb1497
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xedit/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index d34f6c7e98c7..2e129b019cc6 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -9,6 +9,7 @@
   libxaw,
   libxmu,
   libxt,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
     util-macros
+    makeWrapper
   ];
   buildInputs = [
     libx11
@@ -42,9 +44,13 @@ stdenv.mkDerivation rec {
     libxt
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/xedit \
+      --set-default XAPPLRESDIR $out/share/X11/app-defaults'';
+
   configureFlags = [
-    "--with-lispdir=$out/share/X11/xedit/lisp"
-    "--with-appdefaultdir=$out/share/X11/app-defaults"
+    "--with-lispdir=${placeholder "out"}/share/X11/xedit/lisp"
+    "--with-appdefaultdir=${placeholder "out"}/share/X11/app-defaults"
   ];
 
   meta = {
