From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synology-drive-client: test added
Date: Wed, 14 Jan 2026 14:59:22 +0000
Message-ID: <480057.patch.31e66757cebb@nixpkgs.nixlore.dev>
In-Reply-To: <480057@nixpkgs.nixlore.dev>
References: <480057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480057/commits/31e66757cebb2eed5a22147f5610ad168e5f7faa
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/synology-drive-client/package.nix      | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/synology-drive-client/package.nix b/pkgs/by-name/sy/synology-drive-client/package.nix
index ebac377e719c..c73344e4a66e 100644
--- a/pkgs/by-name/sy/synology-drive-client/package.nix
+++ b/pkgs/by-name/sy/synology-drive-client/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  writeScript,
   qt5,
   fetchurl,
   autoPatchelfHook,
@@ -13,6 +12,10 @@
   gtk3,
   pango,
   libxcb,
+  dbus,
+  procps,
+  runCommand,
+  xwayland-run,
 }:
 let
   pname = "synology-drive-client";
@@ -84,7 +87,46 @@ let
       substituteInPlace $out/bin/synology-drive --replace /opt $out/opt
     '';
 
-    passthru = { inherit updateScript; };
+    passthru = {
+      inherit updateScript;
+      tests = {
+        wl =
+          runCommand "${pname}-wayland"
+            {
+              nativeBuildInputs = [
+                linux
+                (xwayland-run.override {
+                  withDbus = true;
+                })
+                procps
+              ];
+            }
+            ''
+              export HOME=$TMPDIR
+              export QT_QPA_PLATFORM=xcb
+
+              xwfb-run -c weston -- \
+                dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- sh -c '
+                echo "Starting Synology Drive..."
+                synology-drive
+
+                sleep 5
+
+                echo "Checking synology sub-processes..."
+                if pgrep -f cloud-drive-connec[t] > /dev/null; then
+                  echo "Synology sub-processes found."
+                  exit 0
+                fi
+
+                echo "Error: synology sub-processes not found."
+                ps -ef | grep "cloud-drive" | grep -v "grep" || echo "No cloud-drive processes found at all."
+                exit 1
+              '
+
+              touch $out
+            '';
+      };
+    };
   });
 
   darwin = stdenv.mkDerivation (finalAttrs: {
