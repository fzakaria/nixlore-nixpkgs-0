From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfakexinerama: rename from libfakeXinerama
Date: Sun, 08 Feb 2026 21:06:06 +0000
Message-ID: <488483.patch.60df75f015a9@nixpkgs.nixlore.dev>
In-Reply-To: <488483@nixpkgs.nixlore.dev>
References: <488483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488483/commits/60df75f015a9091968ab1dbc4b063e60829accab
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/li/libfakeXinerama/package.nix | 49 ---------------------
 pkgs/by-name/li/libfakexinerama/package.nix | 49 +++++++++++++++++++++
 pkgs/by-name/xp/xpra/package.nix            |  4 +-
 pkgs/top-level/aliases.nix                  |  1 +
 4 files changed, 52 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/li/libfakeXinerama/package.nix
 create mode 100644 pkgs/by-name/li/libfakexinerama/package.nix

diff --git a/pkgs/by-name/li/libfakeXinerama/package.nix b/pkgs/by-name/li/libfakeXinerama/package.nix
deleted file mode 100644
index 2b74488e75c6..000000000000
--- a/pkgs/by-name/li/libfakeXinerama/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libx11,
-  libxinerama,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libfakeXinerama";
-  version = "0.1.0";
-
-  src = fetchurl {
-    url = "https://www.xpra.org/src/libfakeXinerama-${finalAttrs.version}.tar.bz2";
-    sha256 = "0gxb8jska2anbb3c1m8asbglgnwylgdr44x9lr8yh91hjxsqadkx";
-  };
-
-  buildInputs = [
-    libx11
-    libxinerama
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    $CC -O2 -Wall fakeXinerama.c -fPIC -o libfakeXinerama.so.1.0 -shared
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 libfakeXinerama.so.1.0 -t "$out/lib"
-    ln -s libfakeXinerama.so.1.0 "$out/lib/libXinerama.so.1.0"
-    ln -s libXinerama.so.1.0 "$out/lib/libXinerama.so.1"
-    ln -s libXinerama.so.1 "$out/lib/libXinerama.so"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://xpra.org/";
-    description = "fakeXinerama for Xpra";
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.nickcao ];
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/by-name/li/libfakexinerama/package.nix b/pkgs/by-name/li/libfakexinerama/package.nix
new file mode 100644
index 000000000000..c1563fe71c72
--- /dev/null
+++ b/pkgs/by-name/li/libfakexinerama/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libx11,
+  libxinerama,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfakexinerama";
+  version = "0.1.0";
+
+  src = fetchurl {
+    url = "https://www.xpra.org/src/libfakeXinerama-${finalAttrs.version}.tar.bz2";
+    sha256 = "0gxb8jska2anbb3c1m8asbglgnwylgdr44x9lr8yh91hjxsqadkx";
+  };
+
+  buildInputs = [
+    libx11
+    libxinerama
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -O2 -Wall fakeXinerama.c -fPIC -o libfakeXinerama.so.1.0 -shared
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 libfakeXinerama.so.1.0 -t "$out/lib"
+    ln -s libfakeXinerama.so.1.0 "$out/lib/libXinerama.so.1.0"
+    ln -s libXinerama.so.1.0 "$out/lib/libXinerama.so.1"
+    ln -s libXinerama.so.1 "$out/lib/libXinerama.so"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://xpra.org/";
+    description = "fakeXinerama for Xpra";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nickcao ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index c482b3071e5c..0554609b4a47 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -18,7 +18,7 @@
   gst_all_1,
   gtk3,
   libappindicator,
-  libfakeXinerama,
+  libfakexinerama,
   librsvg,
   libvpx,
   libwebp,
@@ -250,7 +250,7 @@ effectiveBuildPythonApplication rec {
       --set XPRA_COMMAND "$out/bin/xpra"
       --set XPRA_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb"
       --set XORG_CONFIG_PREFIX ""
-      --prefix LD_LIBRARY_PATH : ${libfakeXinerama}/lib
+      --prefix LD_LIBRARY_PATH : ${libfakexinerama}/lib
       --prefix PATH : ${
         lib.makeBinPath [
           getopt
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..f8f6d48a7df5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -974,6 +974,7 @@ mapAliases {
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
   libevdevplus = throw "'libevdevplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
+  libfakeXinerama = warnAlias "'libfakeXinerama' has been renamed to 'libfakexinerama'" libfakexinerama; # Added 2026-02-08
   libfprint-focaltech-2808-a658 = throw "'libfprint-focaltech-2808-a658' has been removed as it was broken and upstream was taken down"; # Added 2025-11-04
   libfpx = throw "libfpx has been removed as it was unmaintained in Nixpkgs and had known vulnerabilities"; # Added 2025-05-20
   libFS = libfs; # Added 2026-02-04
