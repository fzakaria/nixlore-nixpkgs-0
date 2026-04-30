From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbd: 3.25 -> 3.27.0
Date: Thu, 30 Apr 2026 21:41:04 +0000
Message-ID: <515194.patch.34eedf0de7af@nixpkgs.nixlore.dev>
In-Reply-To: <515194@nixpkgs.nixlore.dev>
References: <515194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515194/commits/34eedf0de7af22333dbf3ac14b0a81d980e032b5
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NetworkBlockDevice/nbd/compare/nbd-3.25...nbd-3.27.0
---
 pkgs/by-name/nb/nbd/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nb/nbd/package.nix b/pkgs/by-name/nb/nbd/package.nix
index 7a813bdef3f9..60389e65a7d7 100644
--- a/pkgs/by-name/nb/nbd/package.nix
+++ b/pkgs/by-name/nb/nbd/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   glib,
   which,
@@ -15,22 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbd";
-  version = "3.25";
+  version = "3.27.0";
 
   src = fetchurl {
     url = "https://github.com/NetworkBlockDevice/nbd/releases/download/nbd-${finalAttrs.version}/nbd-${finalAttrs.version}.tar.xz";
-    hash = "sha256-9cj9D8tXsckmWU0OV/NWQy7ghni+8dQNCI8IMPDL3Qo=";
+    hash = "sha256-QioCrc26sBxiIwfGur7aXITKbG8tTgspk25q6banZi8=";
   };
 
-  patches = [
-    # fix port setting from nbdtab
-    # https://github.com/NetworkBlockDevice/nbd/pull/154
-    (fetchpatch {
-      url = "https://github.com/NetworkBlockDevice/nbd/commit/915444bc0b8a931d32dfb755542f4bd1d37f1449.patch";
-      hash = "sha256-6z+c2cXhY92WPDqRO6AJ5BBf1N38yTgOE1foduIr5Dg=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     which
