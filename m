From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chuck: 1.4.2.0 -> 1.5.5.6, refactor, move to pkgs/by-name
Date: Sun, 23 Nov 2025 15:45:53 +0000
Message-ID: <464301.patch.2bf2d06752e8@nixpkgs.nixlore.dev>
In-Reply-To: <464301@nixpkgs.nixlore.dev>
References: <464301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464301/commits/2bf2d06752e8edff6861380ba292ac7e9b9a24ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/chuck/darwin-limits.patch           | 13 ----
 pkgs/applications/audio/chuck/default.nix     | 51 --------------
 pkgs/by-name/ch/chuck/darwin-limits.patch     | 13 ++++
 pkgs/by-name/ch/chuck/package.nix             | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 83 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/audio/chuck/darwin-limits.patch
 delete mode 100644 pkgs/applications/audio/chuck/default.nix
 create mode 100644 pkgs/by-name/ch/chuck/darwin-limits.patch
 create mode 100644 pkgs/by-name/ch/chuck/package.nix

diff --git a/pkgs/applications/audio/chuck/darwin-limits.patch b/pkgs/applications/audio/chuck/darwin-limits.patch
deleted file mode 100644
index dc98a1726913..000000000000
--- a/pkgs/applications/audio/chuck/darwin-limits.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/core/util_string.cpp	2014-10-27 22:52:11.875981552 +0100
-+++ b/src/core/util_string.cpp	2014-10-27 22:54:18.613001994 +0100
-@@ -40,6 +40,10 @@
- #include <linux/limits.h>
- #endif // __PLATFORM_LINUX__
- 
-+#ifdef __PLATFORM_MACOSX__
-+#include <limits.h>
-+#endif // __PLATFORM_MACOSX__
-+
- #include <stdio.h>
- using namespace std;
- 
diff --git a/pkgs/applications/audio/chuck/default.nix b/pkgs/applications/audio/chuck/default.nix
deleted file mode 100644
index c8bac3d8d664..000000000000
--- a/pkgs/applications/audio/chuck/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  alsa-lib,
-  bison,
-  flex,
-  libsndfile,
-  which,
-  DarwinTools,
-  xcbuild,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.4.2.0";
-  pname = "chuck";
-
-  src = fetchurl {
-    url = "http://chuck.cs.princeton.edu/release/files/chuck-${version}.tgz";
-    sha256 = "sha256-hIwsC9rYgXWSTFqUufKGqoT0Gnsf4nR4KQ0iSVbj8xg=";
-  };
-
-  nativeBuildInputs = [
-    flex
-    bison
-    which
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    DarwinTools
-    xcbuild
-  ];
-
-  buildInputs = [ libsndfile ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
-
-  patches = [ ./darwin-limits.patch ];
-
-  makeFlags = [
-    "-C src"
-    "DESTDIR=$(out)/bin"
-  ];
-  buildFlags = [ (if stdenv.hostPlatform.isDarwin then "mac" else "linux-alsa") ];
-
-  meta = {
-    description = "Programming language for real-time sound synthesis and music creation";
-    homepage = "http://chuck.cs.princeton.edu";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
-    mainProgram = "chuck";
-  };
-}
diff --git a/pkgs/by-name/ch/chuck/darwin-limits.patch b/pkgs/by-name/ch/chuck/darwin-limits.patch
new file mode 100644
index 000000000000..dc98a1726913
--- /dev/null
+++ b/pkgs/by-name/ch/chuck/darwin-limits.patch
@@ -0,0 +1,13 @@
+--- a/src/core/util_string.cpp	2014-10-27 22:52:11.875981552 +0100
++++ b/src/core/util_string.cpp	2014-10-27 22:54:18.613001994 +0100
+@@ -40,6 +40,10 @@
+ #include <linux/limits.h>
+ #endif // __PLATFORM_LINUX__
+ 
++#ifdef __PLATFORM_MACOSX__
++#include <limits.h>
++#endif // __PLATFORM_MACOSX__
++
+ #include <stdio.h>
+ using namespace std;
+ 
diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
new file mode 100644
index 000000000000..981bc503daa3
--- /dev/null
+++ b/pkgs/by-name/ch/chuck/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  bison,
+  flex,
+  pkg-config,
+  darwin,
+  xcbuild,
+  libsndfile,
+  alsa-lib,
+  libjack2,
+  libpulseaudio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.5.5.6";
+  pname = "chuck";
+
+  src = fetchFromGitHub {
+    owner = "ccrma";
+    repo = "chuck";
+    tag = "chuck-${finalAttrs.version}";
+    hash = "sha256-KBmMpycNCjRZJPdRR3HG5nqHQhhVOENciRpiQ7buyok=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+    xcbuild
+  ];
+
+  buildInputs = [
+    libsndfile
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    alsa-lib
+    libpulseaudio
+    libjack2
+  ];
+
+  makeFlags = [
+    "-C src"
+    "DESTDIR=$(out)/bin"
+    # fix hardcoded gcc
+    "CC=cc"
+    "CXX=c++"
+  ];
+  buildFlags = [ (if stdenv.hostPlatform.isDarwin then "mac" else "linux-all") ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=chuck-(.*)" ]; };
+
+  meta = {
+    description = "Programming language for real-time sound synthesis and music creation";
+    homepage = "http://chuck.cs.princeton.edu";
+    license = with lib.licenses; [
+      gpl2Plus
+      # or
+      mit
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    mainProgram = "chuck";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 746d96f57baf..3e36a6a42ee5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10347,10 +10347,6 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
-  chuck = callPackage ../applications/audio/chuck {
-    inherit (darwin) DarwinTools;
-  };
-
   clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
 
   cni = callPackage ../applications/networking/cluster/cni { };
