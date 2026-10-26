From: "nuclearcanopy" <git_l7a153rj3z@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: 2.3 -> 2.6
Date: Mon, 26 Oct 2026 22:26:32 +0000
Message-ID: <579416.patch.7efdbad285c3@nixpkgs.nixlore.dev>
In-Reply-To: <579416@nixpkgs.nixlore.dev>
References: <579416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579416/commits/7efdbad285c30bbc75fb925b98515ffa28fbf9c6
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three releases behind; pulls in a jansson runtime dep (runner/meson.build
JSON output), a libpci dep (pciutils, lspci-based GPU enumeration), and
needs patchShebangs over docs/ too since 2.6 generates man pages via a
docs/reference/igt-gpu-tools/*.py script with a /usr/bin/env shebang that
isn't covered by the existing patchShebangs scope.

Assisted-by: Claude Code, claude-sonnet-5
---
 pkgs/by-name/in/intel-gpu-tools/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index 404cbdc30ff2..7a72752dad87 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -21,6 +21,7 @@
   elfutils,
   glib,
   gsl,
+  jansson,
   json_c,
   kmod,
   libdrm,
@@ -33,6 +34,7 @@
   libxv,
   openssl,
   peg,
+  pciutils,
   procps,
   python3,
   udev,
@@ -43,14 +45,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-gpu-tools";
-  version = "2.3";
+  version = "2.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "drm";
     repo = "igt-gpu-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CkVBImPPM93Q2SVpKzRAREd7cK+SmUgySiuq3LfO2O8=";
+    hash = "sha256-bm6CF8XsonQaWgNK+dN2hHJQ+xug7IM1SmQHybkizGQ=";
   };
 
   nativeBuildInputs = [
@@ -72,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     elfutils
     glib
     gsl
+    jansson
     json_c
     kmod
     libdrm
@@ -84,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxv
     openssl
     peg
+    pciutils
     procps
     python3
     udev
@@ -93,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    patchShebangs lib man scripts tests
+    patchShebangs docs lib man scripts tests
   '';
 
   hardeningDisable = [ "bindnow" ];
