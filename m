From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kreya: 1.19.1 -> 1.21.0 (#562629)
Date: Sun, 13 Sep 2026 18:50:54 +0000
Message-ID: <562980.patch.541541ff5215@nixpkgs.nixlore.dev>
In-Reply-To: <562980@nixpkgs.nixlore.dev>
References: <562980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562980/commits/541541ff52156c3fd61040afc16ddab3e888fc15
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kreya/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
index be353c90ee5a..73582bda854e 100644
--- a/pkgs/by-name/kr/kreya/package.nix
+++ b/pkgs/by-name/kr/kreya/package.nix
@@ -23,12 +23,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kreya";
-  version = "1.19.1";
+  version = "1.21.0";
 
   src = fetchurl {
     url = "https://stable-downloads.kreya.app/${finalAttrs.version}/Kreya-linux-x64.tar.gz";
-    hash = "sha256-l1LeQv2QKI57bXwqi9KMCDtuDiuawLLq1ysx6SbmHKI=";
+    hash = "sha256-ZNSK+L9hLDZi1YuWtlKfjRaX/4CqPHWI9jfNDU6tjmw=";
   };
+  sourceRoot = ".";
 
   nativeBuildInputs = [
     makeWrapper
@@ -47,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/kreya/
     cp -r example-project $out/share/kreya/
     cp -r protoc $out/share/kreya/
-    cp kreya.xml $out/share/kreya/
 
     wrapProgram $out/bin/kreya \
       --set LD_LIBRARY_PATH "$out/lib:${lib.makeLibraryPath libraries}"
