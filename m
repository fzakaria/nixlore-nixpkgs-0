From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyglet: 2.1.12 -> 2.1.16
Date: Sun, 16 Aug 2026 17:48:04 +0000
Message-ID: <553392.patch.44677be8b4b7@nixpkgs.nixlore.dev>
In-Reply-To: <553392@nixpkgs.nixlore.dev>
References: <553392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553392/commits/44677be8b4b792022ab946be538a7fe9064176af
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglet/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 645700a8a923..1abfb430ad53 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -14,6 +14,8 @@
   libxext,
   libx11,
   pillow,
+  gdk-pixbuf,
+  gtk3-x11,
   pytestCheckHook,
   glibc,
   fontconfig,
@@ -26,7 +28,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "2.1.12";
+  version = "2.1.16";
   pname = "pyglet";
   pyproject = true;
 
@@ -34,7 +36,7 @@ buildPythonPackage rec {
     owner = "pyglet";
     repo = "pyglet";
     tag = "v${version}";
-    hash = "sha256-stzz7sxPH6cduhG2ySw/Zg+wdTE/Y0ZeBU90D0Aa2oU=";
+    hash = "sha256-Wnpl2sqaK4AX6v70OjA10B9vMXQoC5QU1BP0UkYnJmU=";
   };
 
   # find_library doesn't reliably work with nix (https://github.com/NixOS/nixpkgs/issues/7307).
@@ -61,6 +63,10 @@ buildPythonPackage rec {
                   path = '${glibc}/lib/libc${ext}.6'
               elif name == 'X11':
                   path = '${libx11}/lib/libX11${ext}'
+              elif name == 'gdk-x11-2.0':
+                  path = '${gtk3-x11}/lib/libgdk-3${ext}'
+              elif name == 'gdk_pixbuf-2.0':
+                  path = '${gdk-pixbuf}/lib/libgdk_pixbuf-2.0${ext}'
               elif name == 'Xext':
                   path = '${libxext}/lib/libXext${ext}'
               elif name == 'fontconfig':
