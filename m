From: "Adrian Castillo" <adr.cas97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lycheeslicer: 8.0.0 -> 8.0.3
Date: Thu, 08 Oct 2026 16:40:44 +0000
Message-ID: <571796.patch.d169e00238ce@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796/commits/d169e00238cec8145fb3575ac4cb5361dd2ccf8d
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to 8.0.3 (upstream switched asset filename tag from GLIBC-235 to GLIB-235)
- Fix OAuth protocol handler link target:
  LycheeSlicer queries /proc/self/exe at runtime to register
  ~/.local/share/applications/lycheeslicer-url-handler.desktop. Under buildFHSEnv,
  /proc/self/exe resolves to the raw unwrapped store path, breaking OAuth
  browser callbacks because the unwrapped binary cannot load shared libraries
  outside the FHS chroot. Add a lightweight LD_PRELOAD shim (preload.c) to
  return 'lycheeslicer' for /proc/self/exe so the generated handler uses
  'Exec=lycheeslicer %u'.
- Install scalable application icon and provide compatibility symlinks for
  desktop file names (LycheeSlicer.desktop, lychee-slicer.desktop,
  and 'Lychee Slicer.desktop').
---
 pkgs/by-name/ly/lycheeslicer/package.nix | 47 ++++++++++++++++++++----
 pkgs/by-name/ly/lycheeslicer/preload.c   | 38 +++++++++++++++++++
 2 files changed, 78 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/ly/lycheeslicer/preload.c

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index cc0951aa0b18..7818de224be4 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -4,32 +4,53 @@
   makeDesktopItem,
   lib,
   libxshmfence,
+  stdenv,
+  runCommand,
   wayland,
   wayland-protocols,
 }:
 let
   pname = "lycheeslicer";
-  version = "8.0.0";
+  version = "8.0.3";
 
   src = fetchurl {
-    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-x86_64.GLIBC-235.AppImage";
-    hash = "sha256-0QXGT5JSEo3QpoIyYyA1f1uU837wJESTfxu7ToXVDnk=";
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-x86_64.GLIB-235.AppImage";
+    hash = "sha256-djXiUB2hak7pcmmHQAm/bWOk7b9YHHRQbgriLRN11Ik=";
   };
 
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+  preload =
+    runCommand "lycheeslicer-preload"
+      {
+        nativeBuildInputs = [ stdenv.cc ];
+      }
+      ''
+        mkdir -p $out/lib
+        $CC -shared -fPIC -O2 ${./preload.c} -o $out/lib/liblychee-preload.so -ldl
+      '';
+
   desktopItem = makeDesktopItem {
-    name = "Lychee Slicer";
+    name = "lycheeslicer";
+    desktopName = "LycheeSlicer";
     genericName = "Resin Slicer";
     comment = "All-in-one 3D slicer for Resin and Filament";
-    desktopName = "LycheeSlicer";
-    noDisplay = false;
+    icon = "lycheeslicer";
     exec = "lycheeslicer %U";
     terminal = false;
     mimeTypes = [
+      "application/x-lychee-slicer"
+      "application/x-lycheeslicer-scene"
       "model/stl"
       "x-scheme-handler/lycheeslicer"
     ];
-    categories = [ "Graphics" ];
+    categories = [
+      "Graphics"
+      "3DGraphics"
+      "Engineering"
+    ];
     keywords = [
+      "3d"
       "STL"
       "Slicer"
       "Printing"
@@ -42,14 +63,26 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+    ln -s lycheeslicer.desktop $out/share/applications/LycheeSlicer.desktop
+    ln -s lycheeslicer.desktop $out/share/applications/lychee-slicer.desktop
+    ln -s lycheeslicer.desktop "$out/share/applications/Lychee Slicer.desktop"
+
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/scalable/apps/LycheeSlicer.svg \
+      $out/share/icons/hicolor/scalable/apps/lycheeslicer.svg
+    ln -s lycheeslicer.svg $out/share/icons/hicolor/scalable/apps/LycheeSlicer.svg
   '';
 
   extraPkgs = _: [
     libxshmfence
     wayland
     wayland-protocols
+    preload
   ];
 
+  profile = ''
+    export LD_PRELOAD="/lib/liblychee-preload.so''${LD_PRELOAD:+:$LD_PRELOAD}"
+  '';
+
   meta = {
     description = "All-in-one 3D slicer for resin and FDM printers";
     homepage = "https://lychee.mango3d.io/";
diff --git a/pkgs/by-name/ly/lycheeslicer/preload.c b/pkgs/by-name/ly/lycheeslicer/preload.c
new file mode 100644
index 000000000000..9c74d1bc26cf
--- /dev/null
+++ b/pkgs/by-name/ly/lycheeslicer/preload.c
@@ -0,0 +1,38 @@
+#define _GNU_SOURCE
+#include <dlfcn.h>
+#include <string.h>
+#include <unistd.h>
+
+/*
+ * LycheeSlicer reads /proc/self/exe in registerProtocolHandler() to generate
+ * ~/.local/share/applications/lycheeslicer-url-handler.desktop for OAuth login.
+ * Inside the FHS environment, /proc/self/exe resolves to the raw un-wrapped
+ * store path (/nix/store/...-extracted/opt/Lychee/LycheeSlicer), which cannot
+ * run outside the FHS container.
+ * Intercepting readlink("/proc/self/exe") to return "lycheeslicer" ensures
+ * the generated desktop file uses "Exec=lycheeslicer %u", which properly
+ * executes via the FHS wrapper on the host.
+ */
+ssize_t readlink(const char *pathname, char *buf, size_t bufsiz) {
+    if (pathname && strcmp(pathname, "/proc/self/exe") == 0) {
+        const char *target = "lycheeslicer";
+        size_t len = strlen(target);
+        if (bufsiz < len) len = bufsiz;
+        memcpy(buf, target, len);
+        return len;
+    }
+    ssize_t (*orig_readlink)(const char *, char *, size_t) = dlsym(RTLD_NEXT, "readlink");
+    return orig_readlink(pathname, buf, bufsiz);
+}
+
+ssize_t readlinkat(int dirfd, const char *pathname, char *buf, size_t bufsiz) {
+    if (pathname && strcmp(pathname, "/proc/self/exe") == 0) {
+        const char *target = "lycheeslicer";
+        size_t len = strlen(target);
+        if (bufsiz < len) len = bufsiz;
+        memcpy(buf, target, len);
+        return len;
+    }
+    ssize_t (*orig_readlinkat)(int, const char *, char *, size_t) = dlsym(RTLD_NEXT, "readlinkat");
+    return orig_readlinkat(dirfd, pathname, buf, bufsiz);
+}
