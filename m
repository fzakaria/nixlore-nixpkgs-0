From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] qrq: fix build with gcc15
Date: Sat, 28 Mar 2026 11:38:30 +0000
Message-ID: <504349.patch.bce776caf665@nixpkgs.nixlore.dev>
In-Reply-To: <504349@nixpkgs.nixlore.dev>
References: <504349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504349/commits/bce776caf665f3649bd5041f9a0e5e0e47b433c0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrq/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
index 192e815a136d..81de69a8cc3a 100644
--- a/pkgs/by-name/qr/qrq/package.nix
+++ b/pkgs/by-name/qr/qrq/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   ncurses,
   pulseaudio,
 }:
@@ -19,6 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
+  patches = [
+    # gcc15, remove after next release
+    (fetchpatch {
+      url = "https://github.com/dj1yfk/qrq/commit/f17363df923cd9d4607478a7406e0c4d3e044aae.patch";
+      hash = "sha256-EzGP6ExqiK30Vb4f8Q06zIP5Bebnw/jWvaAOb3juZMU=";
+      stripLen = 2;
+      extraPrefix = "";
+    })
+  ];
+
   buildInputs = [
     ncurses
     pulseaudio
@@ -33,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace qrq.c \
       --replace-fail '[80]' '[4000]' \
       --replace-fail '80,' '4000,'
+    substituteInPlace Makefile \
+      --replace-fail 'CC=gcc' 'CC=${stdenv.cc.targetPrefix}cc'
   '';
 
   meta = {
