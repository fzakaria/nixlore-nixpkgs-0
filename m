From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] at-spi2-core: enable strictDeps
Date: Fri, 20 Nov 2026 13:51:05 +0000
Message-ID: <590868.patch.6f86f90ca374@nixpkgs.nixlore.dev>
In-Reply-To: <590868@nixpkgs.nixlore.dev>
References: <590868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590868/commits/6f86f90ca3741068154d2e61bf014e4764c90652
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/at-spi2-core/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index b8807eedbe80..3ef70be93eb3 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -17,6 +17,7 @@
   dbus,
   glib,
   dconf,
+  bashNonInteractive,
   libx11,
   libxml2,
   libxtst,
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     libx11
     libxml2
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
@@ -75,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  strictDeps = true;
+
   # fails with "AT-SPI: Couldn't connect to accessibility bus. Is at-spi-bus-launcher running?"
   doCheck = false;
 
