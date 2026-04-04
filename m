From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prrte: 3.0.13 -> 4.1.0
Date: Sat, 04 Apr 2026 22:55:09 +0000
Message-ID: <506779.patch.41463fdd025f@nixpkgs.nixlore.dev>
In-Reply-To: <506779@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779/commits/41463fdd025f7a786e239d6dd69189f60d9f4c64
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prrte/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
index e95860f0a244..48e132e0f8dd 100644
--- a/pkgs/by-name/pr/prrte/package.nix
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -6,6 +6,7 @@
   autoconf,
   automake,
   libtool,
+  pkg-config,
   gitMinimal,
   perl,
   python3,
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prrte";
-  version = "3.0.13";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "openpmix";
     repo = "prrte";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T/iHmSO2isyIjsaiTrNYeTiBobM/9eg7gTP12m7ehno=";
+    hash = "sha256-FO2dFqvJ3Ahc7rE2gAiQhmM5GTc7LJ8nE4y5fe+FgDg=";
     fetchSubmodules = true;
   };
 
@@ -46,10 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     ./autogen.pl
+    patchShebangs --build ./src/util/prte-convert-help.py
   '';
 
   postInstall = ''
     moveToOutput "bin/prte_info" "''${!outputDev}"
+    moveToOutput "bin/prte-info" "''${!outputDev}"
     # Fix a broken symlink, created due to FHS assumptions
     rm "$out/bin/pcc"
     ln -s ${lib.getDev pmix}/bin/pmixcc "''${!outputDev}"/bin/pcc
@@ -66,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     flex
     gitMinimal
+    pkg-config
   ];
 
   buildInputs = [
