From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Mon, 08 Sep 2025 22:25:06 +0000
Message-ID: <440621.c3268226111@nixpkgs.nixlore.dev>
In-Reply-To: <440621@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#issuecomment-3268226111
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a patch you can directly applied in order to solve the above mentioned changes, including fixing the eval

```patch
diff --git a/pkgs/by-name/ap/apophenia/package.nix b/pkgs/by-name/ap/apophenia/package.nix
index 56217e447842..2b8d4799b1ef 100644
--- a/pkgs/by-name/ap/apophenia/package.nix
+++ b/pkgs/by-name/ap/apophenia/package.nix
@@ -1,13 +1,14 @@
 {
   stdenv,
   fetchFromGitHub,
+  autoreconfHook,
   pkg-config,
   gsl,
   sqlite,
   lib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "apophenia";
   version = "1.0";
 
@@ -15,41 +16,37 @@ stdenv.mkDerivation rec {
     owner = "b-k";
     repo = "Apophenia";
     rev = "pkg";
-    sha256 = "1rqz3chdjn98biijl3hyyall9pcbpf2hnkfmaq00k6ddd4g23paw";
+    hash = "sha256-XN0hHmmtmQkAVtVNC4W7i91EqfIeDipjXChZ2SAbH+c=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gsl.dev
-    sqlite.dev
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
   ];
-  propagatedBuildInputs = [
-    gsl.dev
-    sqlite.dev
+
+  buildInputs = [
+    gsl
+    sqlite
   ];
 
   enableParallelBuilding = true;
 
-  configurePhase = ''./configure --prefix=$out'';
-  buildPhase = "make";
-  installPhase = ''
-    make install
-
+  postInstall = ''
     # Ensure callers get our include dir
     if grep -q '^Cflags:[[:space:]]*$' "$out/lib/pkgconfig/apophenia.pc"; then
       sed -i "s|^Cflags:.*$|Cflags: -I$out/include|" "$out/lib/pkgconfig/apophenia.pc"
     fi
 
     # Vendor dep .pc files so Requires: resolves without extra env
-    ln -sf ${gsl.dev}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
-    ln -sf ${sqlite.dev}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"
+    ln -sf ${lib.getDev gsl}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
+    ln -sf ${lib.getDev sqlite}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Apophenia statistical C library (pkg branch)";
     homepage = "http://apophenia.info/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ perihelion ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ perihelion ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab1f96dc6b19..0a6dc406c57f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7287,8 +7287,6 @@ with pkgs;
 
   ansi2html = with python3.pkgs; toPythonApplication ansi2html;
 
-  apophenia = callPackage ../development/libraries/apophenia { };
-
   appstream = callPackage ../development/libraries/appstream { };
 
   argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;

```
