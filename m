From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] jackmix: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:29 +0000
Message-ID: <454032.patch.0d1e5fd68008@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/0d1e5fd68008ccc0c3a830e5213f77afd42192e7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jackmix/default.nix   | 58 ------------------
 .../applications/audio/jackmix/no_error.patch | 13 ----
 pkgs/by-name/ja/jackmix/no_error.patch        | 13 ++++
 pkgs/by-name/ja/jackmix/package.nix           | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 72 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/audio/jackmix/default.nix
 delete mode 100644 pkgs/applications/audio/jackmix/no_error.patch
 create mode 100644 pkgs/by-name/ja/jackmix/no_error.patch
 create mode 100644 pkgs/by-name/ja/jackmix/package.nix

diff --git a/pkgs/applications/audio/jackmix/default.nix b/pkgs/applications/audio/jackmix/default.nix
deleted file mode 100644
index d4a0bf6064a4..000000000000
--- a/pkgs/applications/audio/jackmix/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  scons,
-  qtbase,
-  lash,
-  libjack2,
-  jack ? libjack2,
-  alsa-lib,
-  fetchpatch,
-}:
-
-mkDerivation rec {
-  pname = "jackmix";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "kampfschlaefer";
-    repo = "jackmix";
-    rev = version;
-    sha256 = "0p59411vk38lccn24r7nih10jpgg9i46yc26zpc3x13amxwwpd4h";
-  };
-
-  patches = [
-    ./no_error.patch
-    (fetchpatch {
-      name = "sconstruct-python3.patch";
-      url = "https://github.com/kampfschlaefer/jackmix/commit/3a0c868b267728fdbc69cc3dc1941edac27d97f6.patch";
-      hash = "sha256-MLgxIiZ0+C1IVEci9Q347DR+SJUlPG2N3iPvuhRptJU=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    scons
-    pkg-config
-  ];
-  buildInputs = [
-    qtbase
-    lash
-    jack
-    alsa-lib
-  ];
-
-  installPhase = ''
-    install -D jackmix/jackmix $out/bin/jackmix
-  '';
-
-  meta = with lib; {
-    description = "Matrix-Mixer for the Jack-Audio-connection-Kit";
-    mainProgram = "jackmix";
-    homepage = "https://github.com/kampfschlaefer/jackmix";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ kampfschlaefer ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/jackmix/no_error.patch b/pkgs/applications/audio/jackmix/no_error.patch
deleted file mode 100644
index 593800134e1f..000000000000
--- a/pkgs/applications/audio/jackmix/no_error.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/SConstruct b/SConstruct
-index 8bf6517..a432aa9 100644
---- a/SConstruct
-+++ b/SConstruct
-@@ -16,7 +16,7 @@ env = Environment(
- env.Replace(LIBS="")
- env.Replace(LIBPATH="")
- 
--env.MergeFlags(['-Wall', '-Werror', '-g', '-fpic', '-std=c++11'])
-+env.MergeFlags(['-g', '-fpic', '-std=c++11'])
- 
- tests = {}
- tests.update(env['PKGCONFIG_TESTS'])
diff --git a/pkgs/by-name/ja/jackmix/no_error.patch b/pkgs/by-name/ja/jackmix/no_error.patch
new file mode 100644
index 000000000000..593800134e1f
--- /dev/null
+++ b/pkgs/by-name/ja/jackmix/no_error.patch
@@ -0,0 +1,13 @@
+diff --git a/SConstruct b/SConstruct
+index 8bf6517..a432aa9 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -16,7 +16,7 @@ env = Environment(
+ env.Replace(LIBS="")
+ env.Replace(LIBPATH="")
+ 
+-env.MergeFlags(['-Wall', '-Werror', '-g', '-fpic', '-std=c++11'])
++env.MergeFlags(['-g', '-fpic', '-std=c++11'])
+ 
+ tests = {}
+ tests.update(env['PKGCONFIG_TESTS'])
diff --git a/pkgs/by-name/ja/jackmix/package.nix b/pkgs/by-name/ja/jackmix/package.nix
new file mode 100644
index 000000000000..7b57e6571bcb
--- /dev/null
+++ b/pkgs/by-name/ja/jackmix/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  scons,
+  lash,
+  libjack2,
+  jack ? libjack2,
+  alsa-lib,
+  libsForQt5,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jackmix";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kampfschlaefer";
+    repo = "jackmix";
+    tag = finalAttrs.version;
+    sha256 = "0p59411vk38lccn24r7nih10jpgg9i46yc26zpc3x13amxwwpd4h";
+  };
+
+  patches = [
+    ./no_error.patch
+    (fetchpatch {
+      name = "sconstruct-python3.patch";
+      url = "https://github.com/kampfschlaefer/jackmix/commit/3a0c868b267728fdbc69cc3dc1941edac27d97f6.patch";
+      hash = "sha256-MLgxIiZ0+C1IVEci9Q347DR+SJUlPG2N3iPvuhRptJU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    scons
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    lash
+    jack
+    alsa-lib
+  ];
+
+  installPhase = ''
+    install -D jackmix/jackmix $out/bin/jackmix
+  '';
+
+  meta = with lib; {
+    description = "Matrix-Mixer for the Jack-Audio-connection-Kit";
+    mainProgram = "jackmix";
+    homepage = "https://github.com/kampfschlaefer/jackmix";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ kampfschlaefer ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96ce666dc72a..8b0c025fd583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11578,7 +11578,6 @@ with pkgs;
     subproject = "reader";
   };
 
-  jackmix = libsForQt5.callPackage ../applications/audio/jackmix { };
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
   js8call = qt5.callPackage ../applications/radio/js8call { };
