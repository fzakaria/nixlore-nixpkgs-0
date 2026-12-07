From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duperemove: modernize
Date: Mon, 07 Dec 2026 17:19:53 +0000
Message-ID: <598832.patch.c8a93fdf07ac@nixpkgs.nixlore.dev>
In-Reply-To: <598832@nixpkgs.nixlore.dev>
References: <598832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598832/commits/c8a93fdf07acc7b6ee91fbc8560ccfb0ad56f959
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes unused dependencies, migrates to `env`, runs checkPhase
---
 pkgs/by-name/du/duperemove/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
index ff9b2b7623c6..ff9f5cde64ea 100644
--- a/pkgs/by-name/du/duperemove/package.nix
+++ b/pkgs/by-name/du/duperemove/package.nix
@@ -3,11 +3,9 @@
   stdenv,
   fetchFromGitHub,
   libbsd,
-  libgcrypt,
   xxhash,
   pkg-config,
   glib,
-  linuxHeaders ? stdenv.cc.libc.linuxHeaders,
   sqlite,
   util-linux,
   versionCheckHook,
@@ -42,18 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libbsd
-    libgcrypt
     glib
-    linuxHeaders
     sqlite
     util-linux
     xxhash
   ];
 
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "VERSION=v${finalAttrs.version}"
-  ];
+  env = {
+    PREFIX = placeholder "out";
+    VERSION = finalAttrs.version;
+    IS_RELEASE = 1;
+  };
+
+  doCheck = true;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
