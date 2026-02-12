From: "Paul Grayson" <pdg@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] js8call: move to by-name
Date: Thu, 12 Feb 2026 08:03:21 +0000
Message-ID: <489709.patch.12f8784194dd@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709/commits/12f8784194dda42a742eb7c356040ae646b72383
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d364ec7f991221977466aeec7776da0db3b468e7)
---
 pkgs/applications/radio/js8call/default.nix | 63 ---------------------
 pkgs/by-name/js/js8call/package.nix         | 63 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/radio/js8call/default.nix
 create mode 100644 pkgs/by-name/js/js8call/package.nix

diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
deleted file mode 100644
index fc7fa9564e32..000000000000
--- a/pkgs/applications/radio/js8call/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  hamlib_4,
-  libusb1,
-  cmake,
-  fftw,
-  fftwFloat,
-  qt6,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "js8call";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "js8call";
-    repo = "js8call";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rYXjcmQRRfizJVriZo9yX8x2yYfWpL94Cprx9eFC3ss=";
-  };
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-    pkg-config
-    cmake
-  ];
-
-  buildInputs = [
-    hamlib_4
-    libusb1
-    fftw
-    fftwFloat
-    qt6.qtbase
-    qt6.qtmultimedia
-    qt6.qtserialport
-    boost
-  ];
-
-  prePatch = ''
-    substituteInPlace CMakeLists.txt \
-        --replace "/usr/share/applications" "$out/share/applications" \
-        --replace "/usr/share/pixmaps" "$out/share/icons/hicolor/128x128/apps" \
-        --replace "/usr/bin/" "$out/bin"
-  '';
-
-  meta = {
-    description = "Weak-signal keyboard messaging for amateur radio";
-    longDescription = ''
-      JS8Call is software using the JS8 Digital Mode providing weak signal
-      keyboard to keyboard messaging to Amateur Radio Operators.
-    '';
-    homepage = "http://js8call.com/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      sarcasticadmin
-    ];
-  };
-})
diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
new file mode 100644
index 000000000000..fc7fa9564e32
--- /dev/null
+++ b/pkgs/by-name/js/js8call/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  hamlib_4,
+  libusb1,
+  cmake,
+  fftw,
+  fftwFloat,
+  qt6,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "js8call";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "js8call";
+    repo = "js8call";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-rYXjcmQRRfizJVriZo9yX8x2yYfWpL94Cprx9eFC3ss=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    hamlib_4
+    libusb1
+    fftw
+    fftwFloat
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtserialport
+    boost
+  ];
+
+  prePatch = ''
+    substituteInPlace CMakeLists.txt \
+        --replace "/usr/share/applications" "$out/share/applications" \
+        --replace "/usr/share/pixmaps" "$out/share/icons/hicolor/128x128/apps" \
+        --replace "/usr/bin/" "$out/bin"
+  '';
+
+  meta = {
+    description = "Weak-signal keyboard messaging for amateur radio";
+    longDescription = ''
+      JS8Call is software using the JS8 Digital Mode providing weak signal
+      keyboard to keyboard messaging to Amateur Radio Operators.
+    '';
+    homepage = "http://js8call.com/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      sarcasticadmin
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1265f848f057..771e8e19e77d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11445,8 +11445,6 @@ with pkgs;
 
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
-  js8call = qt5.callPackage ../applications/radio/js8call { };
-
   jwm = callPackage ../applications/window-managers/jwm { };
 
   jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
