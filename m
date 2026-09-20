From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openslide: 4.0.0 -> 4.0.1
Date: Sun, 20 Sep 2026 00:27:56 +0000
Message-ID: <565083.patch.99e979165b7e@nixpkgs.nixlore.dev>
In-Reply-To: <565083@nixpkgs.nixlore.dev>
References: <565083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565083/commits/99e979165b7e88147f23475233606e0aae6d97df
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/openslide/openslide/releases/tag/v4.0.1

Fixes CVE-2026-48977 and CVE-2026-54604.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/op/openslide/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openslide/package.nix b/pkgs/by-name/op/openslide/package.nix
index 9cce3bf27e91..3b0aab8f3887 100644
--- a/pkgs/by-name/op/openslide/package.nix
+++ b/pkgs/by-name/op/openslide/package.nix
@@ -9,7 +9,6 @@
   cairo,
   doxygen,
   glib,
-  gdk-pixbuf,
   libdicom,
   libjpeg,
   libpng,
@@ -23,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openslide";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "openslide";
     repo = "openslide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9LvQ7FG/0E0WpFyIUyrL4Fvn60iYWejjbgdKHMVOFdI=";
+    hash = "sha256-9OrPdhO6ysDL6xSzCGv6IYWvYErZeMwb/VkU9YZp5Zg=";
   };
 
   depsBuildBuild = [
@@ -43,10 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
   ];
 
+  # The upstream developer test suite creates a virtualenv and downloads dependencies.
+  mesonFlags = [ "-Dtest=disabled" ];
+
   buildInputs = [
     cairo
     glib
-    gdk-pixbuf
     libdicom
     libjpeg
     libpng
