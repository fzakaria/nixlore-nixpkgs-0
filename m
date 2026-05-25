From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] hackedbox: fix repository
Date: Mon, 25 May 2026 08:25:00 +0000
Message-ID: <523922.patch.47984a00a803@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/47984a00a8032559bd6304dba328c791cae44bda
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/museoa/hackedbox/
---
 pkgs/by-name/ha/hackedbox/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index bce90fa612ad..9f27b2dec6ec 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   autoreconfHook,
   freetype,
   fribidi,
@@ -21,10 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hackedbox";
   version = "0.8.5.1";
 
-  src = fetchFromGitHub {
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
     owner = "museoa";
     repo = "hackedbox";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-hxfbEj7UxQ19xhetmdi0iyK6ceLUfUvAAyyTbNivlLQ=";
   };
 
@@ -56,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Bastard hacked offspring of Blackbox";
-    homepage = "https://github.com/museoa/hackedbox/";
+    homepage = "https://codeberg.org/museoa/hackedbox";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     inherit (libx11.meta) platforms;
