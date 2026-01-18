From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pypy3Packages.matplotlib: fix shebang to fix build
Date: Sun, 18 Jan 2026 17:53:20 +0000
Message-ID: <481375.patch.042bbfd3e73c@nixpkgs.nixlore.dev>
In-Reply-To: <481375@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375/commits/042bbfd3e73c6b4082502b102691283c12e4a1e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matplotlib/default.nix     | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 7d8f2d812e43..ceb0c0c1349c 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -93,18 +93,23 @@ buildPythonPackage rec {
   # installed under the same path which is not true in Nix.
   # With the following patch we just hard-code these paths into the install
   # script.
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "meson-python>=0.13.1,<0.17.0" meson-python
-
-    patchShebangs tools
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isLinux && interactive) ''
-    # fix paths to libraries in dlopen calls (headless detection)
-    substituteInPlace src/_c_internal_utils.cpp \
-      --replace-fail libX11.so.6 ${libX11}/lib/libX11.so.6 \
-      --replace-fail libwayland-client.so.0 ${wayland}/lib/libwayland-client.so.0
-  '';
+  postPatch =
+    lib.optionalString isPyPy ''
+      substituteInPlace tools/generate_matplotlibrc.py \
+        --replace-fail "/usr/bin/env python3" "/usr/bin/env pypy3"
+    ''
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "meson-python>=0.13.1,<0.17.0" meson-python
+
+      patchShebangs tools
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux && interactive) ''
+      # fix paths to libraries in dlopen calls (headless detection)
+      substituteInPlace src/_c_internal_utils.cpp \
+        --replace-fail libX11.so.6 ${libX11}/lib/libX11.so.6 \
+        --replace-fail libwayland-client.so.0 ${wayland}/lib/libwayland-client.so.0
+    '';
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals enableGtk3 [ gobject-introspection ];
 
