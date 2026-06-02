From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdcss: 1.4.3 -> 1.5.0
Date: Tue, 02 Jun 2026 16:25:50 +0000
Message-ID: <527200.patch.fb17c8b45329@nixpkgs.nixlore.dev>
In-Reply-To: <527200@nixpkgs.nixlore.dev>
References: <527200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527200/commits/fb17c8b453298170781a86be83f6927e7810ac58
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://code.videolan.org/videolan/libdvdcss/-/compare/1.4.3...1.5.0

Changelog: https://code.videolan.org/videolan/libdvdcss/blob/1.5.0/NEWS
---
 pkgs/by-name/li/libdvdcss/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 2f57d64b6145..dac50c6c439d 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -1,20 +1,31 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdcss";
-  version = "1.4.3";
+  version = "1.5.0";
 
-  src = fetchurl {
-    url = "https://get.videolan.org/libdvdcss/${finalAttrs.version}/libdvdcss-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-IzzJL13AHF06lvWzWCvn1c7lo1pS06CBWHRdPYYHAHk=";
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = "libdvdcss";
+    tag = finalAttrs.version;
+    hash = "sha256-xQWfAfxqsaLZN0HMozsqY5mSIO9KvZ5RAb4bj/f6WWo=";
   };
 
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
   meta = {
     homepage = "http://www.videolan.org/developers/libdvdcss.html";
+    changelog = "https://code.videolan.org/videolan/libdvdcss/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library for decrypting DVDs";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
