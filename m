From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvas-scanner: 23.28.0 -> 23.52.12
Date: Sun, 15 Nov 2026 11:47:22 +0000
Message-ID: <588562.patch.7c42ad76e2ac@nixpkgs.nixlore.dev>
In-Reply-To: <588562@nixpkgs.nixlore.dev>
References: <588562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588562/commits/7c42ad76e2aca23bc9fe812f984c64e860d708dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/greenbone/openvas-scanner/blob/refs/tags/v23.52.12/changelog.toml
---
 pkgs/by-name/op/openvas-scanner/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openvas-scanner/package.nix b/pkgs/by-name/op/openvas-scanner/package.nix
index 72637f8f05f4..fb03c22a9d8d 100644
--- a/pkgs/by-name/op/openvas-scanner/package.nix
+++ b/pkgs/by-name/op/openvas-scanner/package.nix
@@ -6,6 +6,7 @@
   curl,
   doxygen,
   fetchFromGitHub,
+  file,
   git,
   glib,
   gnutls,
@@ -31,17 +32,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvas-scanner";
-  version = "23.28.0";
+  version = "23.52.12";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "openvas-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ggmex/BmAVgdE1JNM3kybEmr/uKqrIl8JdSoBnsg+40=";
+    hash = "sha256-7rbzJdE1Jjc2qB9mtOnjUbyEiBtZsDkJIOEUxsT+3Qk=";
   };
 
-  # fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=sign-compare";
 
   nativeBuildInputs = [
     cmake
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bison
     curl
+    file
     glib
     gnutls
     gpgme
