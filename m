From: "Fea" <feathecutie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasin-nanpa: 3.1.0 -> 4.0.2
Date: Mon, 25 Aug 2025 15:39:05 +0000
Message-ID: <436804.patch.b0bf4207b409@nixpkgs.nixlore.dev>
In-Reply-To: <436804@nixpkgs.nixlore.dev>
References: <436804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436804/commits/b0bf4207b409790b2c4cb29d1c4767ca2ac07643
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasin-nanpa/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nasin-nanpa/package.nix b/pkgs/by-name/na/nasin-nanpa/package.nix
index de98f92b4ad1..78560f0446ce 100644
--- a/pkgs/by-name/na/nasin-nanpa/package.nix
+++ b/pkgs/by-name/na/nasin-nanpa/package.nix
@@ -2,15 +2,16 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "nasin-nanpa";
-  version = "3.1.0";
+  version = "4.0.2";
 
   src = fetchurl {
     url = "https://github.com/ETBCOR/nasin-nanpa/releases/download/n${version}/nasin-nanpa-${version}.otf";
-    hash = "sha256-remTvvOt7kpvTdq9H8tFI2yU+BtqePXlDDLQv/jtETU=";
+    hash = "sha256-eWPcFUo0yE2r4cL3kyFBcdHp0RBKUF3kgYqV5B55w0M=";
   };
 
   dontUnpack = true;
@@ -20,9 +21,11 @@ stdenvNoCC.mkDerivation rec {
     cp $src $out/share/fonts/opentype/nasin-nanpa.otf
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://github.com/ETBCOR/nasin-nanpa";
-    description = "UCSUR OpenType monospaced font for the Toki Pona writing system, Sitelen Pona";
+    description = ''UCSUR OpenType monospaced font for the Toki Pona writing system, Sitelen Pona ("main" version; uses UCSUR and ligatures from latin characters)'';
     longDescription = ''
       ni li nasin pi sitelen pona.
       sitelen ale pi nasin ni li sama mute weka.
@@ -30,6 +33,9 @@ stdenvNoCC.mkDerivation rec {
     '';
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ somasis ];
+    maintainers = with maintainers; [
+      somasis
+      feathecutie
+    ];
   };
 }
