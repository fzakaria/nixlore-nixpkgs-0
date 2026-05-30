From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygobject3: add option to build without cairo
Date: Sat, 30 May 2026 21:41:34 +0000
Message-ID: <526138.patch.e1fef8d0991b@nixpkgs.nixlore.dev>
In-Reply-To: <526138@nixpkgs.nixlore.dev>
References: <526138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526138/commits/e1fef8d0991be7a9047b2976699a9997e64f0d89
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/pygobject/-/blob/3.54.5/meson_options.txt?ref_type=tags#L2
---
 pkgs/development/python-modules/pygobject/3.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index b912d6b04bb8..bd188603d0dd 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -13,6 +13,8 @@
   ninja,
   gnome,
   python,
+
+  withCairo ? true,
 }:
 
 buildPythonPackage rec {
@@ -41,14 +43,18 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    cairo
     glib
   ]
+  ++ lib.optionals withCairo [
+    cairo
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ ncurses ];
 
   propagatedBuildInputs = [
-    pycairo
     gobject-introspection # e.g. try building: python3Packages.urwid python3Packages.pydbus
+  ]
+  ++ lib.optionals withCairo [
+    pycairo
   ];
 
   # Fixes https://github.com/NixOS/nixpkgs/issues/378447
@@ -61,7 +67,9 @@ buildPythonPackage rec {
     # This is only used for figuring out what version of Python is in
     # use, and related stuff like figuring out what the install prefix
     # should be, but it does need to be able to execute Python code.
-    "-Dpython=${python.pythonOnBuildForHost.interpreter}"
+    (lib.mesonOption "python" python.pythonOnBuildForHost.interpreter)
+
+    (lib.mesonEnable "pycairo" withCairo)
   ];
 
   passthru = {
