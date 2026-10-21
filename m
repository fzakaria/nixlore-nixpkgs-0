From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeql: 2.27.1 -> 2.27.2
Date: Wed, 21 Oct 2026 03:04:32 +0000
Message-ID: <576657.patch.c5b54ace562f@nixpkgs.nixlore.dev>
In-Reply-To: <576657@nixpkgs.nixlore.dev>
References: <576657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576657/commits/c5b54ace562fc14de5385f18a896f149bd740d48
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeql/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 26761ea2ec90..447b76fd4c68 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -9,13 +9,13 @@
   libxext,
   libx11,
   freetype,
-  jdk17,
+  jdk21,
   curl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.27.1";
+  version = "2.27.2";
 
   dontConfigure = true;
   dontBuild = true;
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
-    hash = "sha256-JUqJ9nsCYa8UIeuj+cPw2vAep0lJry6QcaSn20cokDU=";
+    hash = "sha256-ID/iVfTYwxFrPk3998gbq9lNRCDBNQIvT7WB1GAGKww=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxtst
     libxrender
     freetype
-    jdk17
+    jdk21
     (lib.getLib stdenv.cc.cc)
     curl
   ];
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     # the codeql packaged java dist, but we DO want to patch the extractors
     # as well as the builders which are ELF binaries for the most part
     rm -rf $out/codeql/tools/linux64/java
-    ln -s ${jdk17} $out/codeql/tools/linux64/java
+    ln -s ${jdk21} $out/codeql/tools/linux64/java
 
     ln -s $out/codeql/codeql $out/bin/
   '';
