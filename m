From: "geb" <geb@geb.company>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcurse: 4.8.1 -> 4.8.2
Date: Wed, 27 Aug 2025 20:36:12 +0000
Message-ID: <437663.patch.713e8b46a96d@nixpkgs.nixlore.dev>
In-Reply-To: <437663@nixpkgs.nixlore.dev>
References: <437663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437663/commits/713e8b46a96d808a9b694c2a48a8b9342f3462bb
X-GitHub-Login: gwmma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.calcurse.org/files/changes.html
---
 pkgs/by-name/ca/calcurse/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calcurse/package.nix b/pkgs/by-name/ca/calcurse/package.nix
index 944b7c5ef7f7..83f775b36165 100644
--- a/pkgs/by-name/ca/calcurse/package.nix
+++ b/pkgs/by-name/ca/calcurse/package.nix
@@ -7,15 +7,16 @@
   python3,
   python3Packages,
   makeWrapper,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
   pname = "calcurse";
-  version = "4.8.1";
+  version = "4.8.2";
 
   src = fetchurl {
     url = "https://calcurse.org/files/${pname}-${version}.tar.gz";
-    hash = "sha256-2GuzcBT9abjYPMuQSsl5xrjd9Z7j28gPWidFJeTVgwo=";
+    hash = "sha256-qjakNHUuTG34bOG7eyI+BBr8m9zgVqvTwuZTidQS6HI=";
   };
 
   buildInputs = [
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
     python3
     python3Packages.wrapPython
   ];
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
 
   postInstall = ''
     patchShebangs .
