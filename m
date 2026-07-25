From: "Sakurai Momoka" <sakumomo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tetrd: 1.3.1-1 -> 1.3.2
Date: Sat, 25 Jul 2026 18:03:25 +0000
Message-ID: <545701.patch.5a57fdb367ab@nixpkgs.nixlore.dev>
In-Reply-To: <545701@nixpkgs.nixlore.dev>
References: <545701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545701/commits/5a57fdb367ab854228c2ae92156bff04c4ed0c93
X-GitHub-Login: sakuumomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the archived upstream tarball and add lnsock, a small privileged
helper that symlinks GUI socket paths under /run/tetrd-*.sock to the
daemon socket. The app wrapper scrapes the first logged path and calls
the security wrapper when services.tetrd.enable is set.

Assisted-by: Grok 4.5 (xAI)
---
 pkgs/by-name/te/tetrd/lnsock.c    |  91 ++++++++++++++++++++++++++
 pkgs/by-name/te/tetrd/package.nix | 104 +++++++++++++++++++++++-------
 2 files changed, 173 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/te/tetrd/lnsock.c

diff --git a/pkgs/by-name/te/tetrd/lnsock.c b/pkgs/by-name/te/tetrd/lnsock.c
new file mode 100644
index 000000000000..0b0884057ecb
--- /dev/null
+++ b/pkgs/by-name/te/tetrd/lnsock.c
@@ -0,0 +1,91 @@
+/* Symlink GUI client paths to the daemon socket:
+ *   /run/tetrd-<hex>.sock → /run/tetrd/run/tetrd.sock
+ */
+
+#include <errno.h>
+#include <glob.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+
+static const char *const SERVICE_SOCK = "/run/tetrd/run/tetrd.sock";
+static const char PREFIX[] = "/run/tetrd-";
+static const char SUFFIX[] = ".sock";
+/* Bound so a world-executable cap wrapper cannot flood /run with long names. */
+static const size_t HEX_MIN = 8;
+static const size_t HEX_MAX = 64;
+
+static int path_allowed(const char *path) {
+    size_t len, hex_lo, hex_hi, hex_len, i;
+
+    if (strncmp(path, PREFIX, sizeof(PREFIX) - 1) != 0)
+        return 0;
+
+    len = strlen(path);
+    hex_lo = sizeof(PREFIX) - 1;
+    if (len <= hex_lo + sizeof(SUFFIX) - 1)
+        return 0;
+
+    hex_hi = len - (sizeof(SUFFIX) - 1);
+    if (strcmp(path + hex_hi, SUFFIX) != 0)
+        return 0;
+
+    hex_len = hex_hi - hex_lo;
+    if (hex_len < HEX_MIN || hex_len > HEX_MAX)
+        return 0;
+
+    /* App logs lowercase hex only. */
+    for (i = hex_lo; i < hex_hi; i++) {
+        char c = path[i];
+        if (!((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f')))
+            return 0;
+    }
+    return 1;
+}
+
+static void cleanup_old_sockets(void) {
+    glob_t gl = {0};
+
+    if (glob("/run/tetrd-*.sock", 0, NULL, &gl) != 0)
+        return;
+
+    for (size_t i = 0; i < gl.gl_pathc; i++) {
+        if (!path_allowed(gl.gl_pathv[i]))
+            continue;
+        if (unlink(gl.gl_pathv[i]) != 0 && errno != ENOENT)
+            fprintf(stderr, "tetrd-lnsock: warning: could not remove %s: %s\n",
+                    gl.gl_pathv[i], strerror(errno));
+    }
+    globfree(&gl);
+}
+
+int main(int argc, char *argv[]) {
+    if (argc != 2) {
+        fprintf(stderr, "usage: tetrd-lnsock /run/tetrd-<hash>.sock | --cleanup\n");
+        return 1;
+    }
+
+    if (strcmp(argv[1], "--cleanup") == 0) {
+        cleanup_old_sockets();
+        return 0;
+    }
+
+    if (!path_allowed(argv[1])) {
+        fprintf(stderr, "tetrd-lnsock: refusing invalid target: %s\n", argv[1]);
+        return 1;
+    }
+
+    cleanup_old_sockets();
+
+    if (unlink(argv[1]) != 0 && errno != ENOENT) {
+        perror("tetrd-lnsock: unlink");
+        return 1;
+    }
+
+    if (symlink(SERVICE_SOCK, argv[1]) != 0) {
+        perror("tetrd-lnsock: symlink");
+        return 1;
+    }
+
+    return 0;
+}
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index 2f0640e3445f..5f4aea3fc9f6 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  writeShellApplication,
   autoPatchelfHook,
   makeWrapper,
   c-ares,
@@ -22,20 +23,20 @@
   udev,
   libgbm,
   libGL,
+  coreutils,
+  nixosTests,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tetrd";
-  version = "1.3.1-1";
+  version = "1.3.2";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20260108185127/https://download.tetrd.app/files/tetrd.linux_amd64.pkg.tar.xz";
-    sha256 = "0mpixs20jrxkbxvd7nl0p664jgqfp3m6qf7kmsj7frkhky697fbm";
+    url = "https://web.archive.org/web/20260718025953/https://download.tetrd.app/files/tetrd.linux_amd64.pkg.tar.xz";
+    hash = "sha256-hn3p+iUF7JYQ+TFGbJqvqwDvzgoCfc5SduBgtAExHS0=";
   };
 
   sourceRoot = ".";
   dontConfigure = true;
-  dontBuild = true;
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -43,15 +44,14 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libGL
     c-ares
     ffmpeg
     libevent
     libvpx
     libxslt
+    libxtst
     libxscrnsaver
     libxdamage
-    libxtst
     minizip
     nss
     re2
@@ -61,34 +61,94 @@ stdenv.mkDerivation rec {
     libappindicator
     udev
     libgbm
+    libGL
   ];
 
-  installPhase = ''
-    runHook preInstall
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p opt/Tetrd/bin
+    $CC -O2 -Wall -Wextra -o opt/Tetrd/bin/lnsock ${./lnsock.c}
+    runHook postBuild
+  '';
 
-    mkdir -p $out/opt
-    cp -r $sourceRoot/opt/Tetrd $out/opt
-    cp -r $sourceRoot/usr/share $out
+  installPhase =
+    let
+      # Scrapes GUI logs for /run/tetrd-*.sock and links them to the service.
+      # Needs services.tetrd.enable (security.wrappers.tetrd-lnsock).
+      appWrapper = writeShellApplication {
+        name = "tetrd-app-wrapper";
+        runtimeInputs = [ coreutils ];
+        text = ''
+          LNSOCK=/run/wrappers/bin/tetrd-lnsock
+          TETRD="''${TETRD:?TETRD must be set by the outer wrapper}"
 
-    wrapProgram $out/opt/Tetrd/tetrd \
-      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath buildInputs}
+          if [[ ! -e $LNSOCK ]]; then
+            echo "tetrd: enable services.tetrd.enable for the socket linker" >&2
+            exit 1
+          fi
 
-    mkdir $out/bin
-    ln -s $out/opt/Tetrd/tetrd $out/bin/tetrd
+          trap '"$LNSOCK" --cleanup || true' EXIT
 
-    runHook postInstall
-  '';
+          # Link only the first path the app prints this run.
+          created=false
+          set +e
+          stdbuf -oL -eL "$TETRD" "$@" 2>&1 | while IFS= read -r line || [[ -n $line ]]; do
+            printf '%s\n' "$line"
+            if ! $created && [[ $line =~ (/run/tetrd-[0-9a-f]+\.sock) ]]; then
+              target="''${BASH_REMATCH[1]}"
+              echo "tetrd: linking $target → /run/tetrd/run/tetrd.sock" >&2
+              "$LNSOCK" "$target" && created=true
+            fi
+          done
+          status=''${PIPESTATUS[0]}
+          set -e
+          exit "$status"
+        '';
+      };
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp -a opt $out
+      cp -a usr/share $out
+
+      ln -s /var/lib/Tetrd/config.toml $out/opt/Tetrd/bin/config.toml
+      ln -s /var/lib/Tetrd/devices.json $out/opt/Tetrd/bin/devices.json
+
+      mv $out/opt/Tetrd/tetrd $out/opt/Tetrd/.tetrd-wrapped
+      makeWrapper ${lib.getExe appWrapper} $out/opt/Tetrd/tetrd \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
+        --set TETRD $out/opt/Tetrd/.tetrd-wrapped
+
+      ln -s $out/opt/Tetrd/tetrd $out/bin/tetrd-app
+      ln -s $out/bin/tetrd-app $out/bin/tetrd
+      ln -s $out/opt/Tetrd/bin/tetrd $out/bin/tetrd-service
+
+      runHook postInstall
+    '';
 
   postFixup = ''
-    substituteInPlace $out/share/applications/tetrd.desktop --replace /opt $out/opt
+    substituteInPlace $out/share/applications/tetrd.desktop \
+      --replace-fail /opt/Tetrd/tetrd $out/bin/tetrd
   '';
 
+  passthru.tests = { inherit (nixosTests) tetrd; };
+
   meta = {
-    description = "Share your internet connection from your device to your PC and vice versa through a USB cable";
+    description = "USB tethering and reverse-tethering";
+    longDescription = ''
+      USB tethering and reverse-tethering between a PC and a mobile device.
+
+      Enable `services.tetrd.enable` so the GUI can talk to the daemon (socket
+      linker under `/run/wrappers`) and so USB access and optional resolvconf
+      DNS integration are set up. Prefer that over the app's "run at startup"
+      toggle, which does not work with the service's dynamic user account.
+    '';
     homepage = "https://tetrd.app";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     mainProgram = "tetrd";
   };
-}
+})
