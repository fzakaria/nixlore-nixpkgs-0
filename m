From: "Adrian Castillo" <adr.cas97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lycheeslicer: replace preload shim with bwrap config
Date: Thu, 08 Oct 2026 16:40:45 +0000
Message-ID: <571796.patch.f18289632a67@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796/commits/f18289632a676aa9633a6f93082069434dc16ccd
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 44 ++++++++++++++++--------
 pkgs/by-name/ly/lycheeslicer/preload.c   | 38 --------------------
 2 files changed, 30 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/ly/lycheeslicer/preload.c

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 7818de224be4..d534f31ab9f7 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -4,8 +4,8 @@
   makeDesktopItem,
   lib,
   libxshmfence,
-  stdenv,
-  runCommand,
+  coreutils,
+  writeText,
   wayland,
   wayland-protocols,
 }:
@@ -20,15 +20,18 @@ let
 
   appimageContents = appimageTools.extract { inherit pname version src; };
 
-  preload =
-    runCommand "lycheeslicer-preload"
-      {
-        nativeBuildInputs = [ stdenv.cc ];
-      }
-      ''
-        mkdir -p $out/lib
-        $CC -shared -fPIC -O2 ${./preload.c} -o $out/lib/liblychee-preload.so -ldl
-      '';
+  # LycheeSlicer 8 regenerates this on every start (for the OAuth login callback),
+  # with Exec= pointing at the unwrapped binary, which can't run outside the FHS env.
+  urlHandler = writeText "lycheeslicer-url-handler.desktop" ''
+    [Desktop Entry]
+    Type=Application
+    Name=LycheeSlicer URL Handler
+    Exec=lycheeslicer %u
+    StartupNotify=false
+    Terminal=false
+    NoDisplay=true
+    MimeType=x-scheme-handler/lycheeslicer;
+  '';
 
   desktopItem = makeDesktopItem {
     name = "lycheeslicer";
@@ -76,13 +79,26 @@ appimageTools.wrapType2 {
     libxshmfence
     wayland
     wayland-protocols
-    preload
   ];
 
-  profile = ''
-    export LD_PRELOAD="/lib/liblychee-preload.so''${LD_PRELOAD:+:$LD_PRELOAD}"
+  extraPreBwrapCmds = ''
+    # Install the URL handler read-only, so the app can't overwrite it with a broken one.
+    handler="$HOME/.local/share/applications/lycheeslicer-url-handler.desktop"
+    ${coreutils}/bin/rm -f "$handler"
+    ${coreutils}/bin/install -Dm444 ${urlHandler} "$handler"
+
+    # The license check reads the machine UUID only from /var/lib/dbus/machine-id,
+    # which NixOS doesn't have. The host /var is bind-mounted, so bwrap can't add it
+    # there: put a tmpfs over /var/lib, rebind the host entries and add machine-id.
+    varlib_mounts=(--tmpfs /var/lib)
+    for d in /var/lib/*; do
+      [[ $d == /var/lib/dbus ]] || varlib_mounts+=(--bind "$d" "$d")
+    done
+    varlib_mounts+=(--ro-bind /etc/machine-id /var/lib/dbus/machine-id)
   '';
 
+  extraBwrapArgs = [ "\"\${varlib_mounts[@]}\"" ];
+
   meta = {
     description = "All-in-one 3D slicer for resin and FDM printers";
     homepage = "https://lychee.mango3d.io/";
diff --git a/pkgs/by-name/ly/lycheeslicer/preload.c b/pkgs/by-name/ly/lycheeslicer/preload.c
deleted file mode 100644
index 9c74d1bc26cf..000000000000
--- a/pkgs/by-name/ly/lycheeslicer/preload.c
+++ /dev/null
@@ -1,38 +0,0 @@
-#define _GNU_SOURCE
-#include <dlfcn.h>
-#include <string.h>
-#include <unistd.h>
-
-/*
- * LycheeSlicer reads /proc/self/exe in registerProtocolHandler() to generate
- * ~/.local/share/applications/lycheeslicer-url-handler.desktop for OAuth login.
- * Inside the FHS environment, /proc/self/exe resolves to the raw un-wrapped
- * store path (/nix/store/...-extracted/opt/Lychee/LycheeSlicer), which cannot
- * run outside the FHS container.
- * Intercepting readlink("/proc/self/exe") to return "lycheeslicer" ensures
- * the generated desktop file uses "Exec=lycheeslicer %u", which properly
- * executes via the FHS wrapper on the host.
- */
-ssize_t readlink(const char *pathname, char *buf, size_t bufsiz) {
-    if (pathname && strcmp(pathname, "/proc/self/exe") == 0) {
-        const char *target = "lycheeslicer";
-        size_t len = strlen(target);
-        if (bufsiz < len) len = bufsiz;
-        memcpy(buf, target, len);
-        return len;
-    }
-    ssize_t (*orig_readlink)(const char *, char *, size_t) = dlsym(RTLD_NEXT, "readlink");
-    return orig_readlink(pathname, buf, bufsiz);
-}
-
-ssize_t readlinkat(int dirfd, const char *pathname, char *buf, size_t bufsiz) {
-    if (pathname && strcmp(pathname, "/proc/self/exe") == 0) {
-        const char *target = "lycheeslicer";
-        size_t len = strlen(target);
-        if (bufsiz < len) len = bufsiz;
-        memcpy(buf, target, len);
-        return len;
-    }
-    ssize_t (*orig_readlinkat)(int, const char *, char *, size_t) = dlsym(RTLD_NEXT, "readlinkat");
-    return orig_readlinkat(dirfd, pathname, buf, bufsiz);
-}
