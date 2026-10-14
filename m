From: "Jakob Hellermann" <hellermann@sipgate.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baresip: 4.11.0 -> 4.12.0
Date: Wed, 14 Oct 2026 12:39:30 +0000
Message-ID: <573996.patch.779b828f6b16@nixpkgs.nixlore.dev>
In-Reply-To: <573996@nixpkgs.nixlore.dev>
References: <573996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573996/commits/779b828f6b166cbfc57a1db8a95e88a5f23f390e
X-GitHub-Login: jakobhellermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: zai-org/GLM-5.3
---
 pkgs/by-name/ba/baresip/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 6fac4a55cda5..5404fa586a43 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -31,14 +31,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "4.11.0";
+  version = "4.12.0";
   pname = "baresip";
 
   src = fetchFromGitHub {
     owner = "baresip";
     repo = "baresip";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GMR1XteY8IjbebRzD4FxCRqbrwP3kPbV8oW/+L85eLs=";
+    hash = "sha256-YwbUFAN3Vt9FsjYX8G91O8GgE6+Eh+CUMTSeV/sWHWE=";
   };
 
   patches = [
@@ -47,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     substituteInPlace cmake/FindGTK3.cmake --replace-fail GTK3_CFLAGS_OTHER ""
+    # Fix incorrect path joining in cmake
+    # https://github.com/NixOS/nixpkgs/issues/144170
+    substituteInPlace packaging/libbaresip.pc.in \
+      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' \
+                     'libdir=@CMAKE_INSTALL_FULL_LIBDIR@'
   ''
   + lib.optionalString (!dbusSupport) ''
     substituteInPlace cmake/modules.cmake --replace-fail 'list(APPEND MODULES ctrl_dbus)' ""
