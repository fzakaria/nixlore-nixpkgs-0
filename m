From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lsdvd: 0.17 -> 0.21
Date: Sun, 08 Nov 2026 00:38:41 +0000
Message-ID: <584774.patch.3f350167b00a@nixpkgs.nixlore.dev>
In-Reply-To: <584774@nixpkgs.nixlore.dev>
References: <584774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584774/commits/3f350167b00a2e9f600ed0f0a56aa1bdccd3d6af
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow upstream Git tags; the SourceForge tarball feed stops at 0.17.

Assisted-by: Codex, GPT-6-Astra medium
---
 pkgs/by-name/ls/lsdvd/package.nix | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ls/lsdvd/package.nix b/pkgs/by-name/ls/lsdvd/package.nix
index 8c4357c004b9..02ad82fba668 100644
--- a/pkgs/by-name/ls/lsdvd/package.nix
+++ b/pkgs/by-name/ls/lsdvd/package.nix
@@ -1,21 +1,33 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
+  autoreconfHook,
   libdvdread,
+  libxml2,
   pkg-config,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsdvd";
-  version = "0.17";
-  src = fetchurl {
-    url = "mirror://sourceforge/lsdvd/lsdvd-${finalAttrs.version}.tar.gz";
-    sha256 = "1274d54jgca1prx106iyir7200aflr70bnb1kawndlmcckcmnb3x";
+  version = "0.21";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/lsdvd/git";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-NCMd0gj8jF0xpixMz3Vp77O+vG/Qso98HxFwoB+b3Zc=";
   };
 
-  buildInputs = [ libdvdread ];
-  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libdvdread
+    libxml2
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     homepage = "https://sourceforge.net/projects/lsdvd/";
