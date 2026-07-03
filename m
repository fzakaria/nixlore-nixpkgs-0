From: "Mark Stosberg" <mark@stosberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashmount: add runtime dependencies
Date: Fri, 03 Jul 2026 02:40:51 +0000
Message-ID: <538010.patch.274049c58c50@nixpkgs.nixlore.dev>
In-Reply-To: <538010@nixpkgs.nixlore.dev>
References: <538010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538010/commits/274049c58c50e26b55a0a0b6fe9491012fc07f2a
X-GitHub-Login: markstos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashmount/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/ba/bashmount/package.nix b/pkgs/by-name/ba/bashmount/package.nix
index 2b8f6ca3c366..336d31a5b14b 100644
--- a/pkgs/by-name/ba/bashmount/package.nix
+++ b/pkgs/by-name/ba/bashmount/package.nix
@@ -2,6 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  cryptsetup,
+  eject,
+  gnugrep,
+  gnused,
+  less,
+  udisks,
+  util-linux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1irw47s6i1qwxd20cymzlfw5sv579cw877l27j3p66qfhgadwxrl";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp bashmount $out/bin
@@ -31,6 +42,22 @@ stdenv.mkDerivation (finalAttrs: {
     cp NEWS    $out/share/doc/bashmount
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/bashmount \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          cryptsetup
+          eject
+          gnugrep
+          gnused
+          less
+          udisks
+          util-linux
+        ]
+      }
+  '';
+
   meta = {
     homepage = "https://github.com/jamielinux/bashmount";
     description = "Menu-driven bash script for the management of removable media with udisks";
