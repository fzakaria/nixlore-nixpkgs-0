From: "Sinjin2300" <root@sinjin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fixed formatting issues and made consistent with finalAttrs pattern
Date: Tue, 16 Dec 2025 02:21:03 +0000
Message-ID: <471222.patch.c075ed4e7d61@nixpkgs.nixlore.dev>
In-Reply-To: <471222@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222/commits/c075ed4e7d61402e76236819446ef94a5ed407a7
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bincrypter/package.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
index 692faae9af87..84188fae88a2 100644
--- a/pkgs/by-name/bi/bincrypter/package.nix
+++ b/pkgs/by-name/bi/bincrypter/package.nix
@@ -1,41 +1,50 @@
 {
-  pkgs,
   lib,
   fetchFromGitHub,
   stdenv,
+  perl,
+  openssl,
+  makeWrapper,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bincrypter";
   version = "1.3";
 
   src = fetchFromGitHub {
     owner = "hackerschoice";
     repo = "bincrypter";
-    rev = "master";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-5xymjIHgYm0d3vpdNVpagq0tnUV2HlLV2DdcCXSso+Y=";
   };
 
-  buildInputs = with pkgs; [
+  buildInputs = [
     perl
     openssl
   ];
 
-  nativeBuildInputs = with pkgs; [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     cp bincrypter.sh $out/bin/bincrypter
 
+    runHook postInstall
+  '';
+
+  postInstall = ''
     wrapProgram $out/bin/bincrypter \
       --prefix PATH : ${
         lib.makeBinPath [
-          pkgs.perl
-          pkgs.openssl
+          perl
+          openssl
         ]
       }
   '';
+
   meta = {
     description = "Pack/Encrypt/Obfuscate ELF + SHELL scripts";
     homepage = "https://github.com/hackerschoice/bincrypter";
@@ -44,4 +53,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ sinjin2300 ];
     mainProgram = "bincrypter";
   };
-}
+})
