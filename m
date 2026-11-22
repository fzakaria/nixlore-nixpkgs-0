From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rosec: 0.0.34 -> 0.0.40
Date: Sun, 22 Nov 2026 09:08:59 +0000
Message-ID: <591653.patch.115143b90a62@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/115143b90a6299868cce638387af00b461a6c782
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 .../by-name/ro/rosec-bitwarden-pm/package.nix |  2 +-
 .../by-name/ro/rosec-bitwarden-sm/package.nix |  2 +-
 .../ro/rosec-gnome-keyring/package.nix        |  2 +-
 pkgs/by-name/ro/rosec/package.nix             | 23 ++++++++++++++++---
 4 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
index 6a70da1aef62..8d527b904581 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-bitwarden-pm";
 
-  cargoHash = "sha256-TAP1G0QJGg3w0lKCUHTsfVvwON7nSlcM4jhtIB+WByQ=";
+  cargoHash = "sha256-8UdlzBe+igpM8OwtYCJDkm5NqEA01iGDrQVwaOQWJ+M=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
index 80e8492abcc7..8872015019e9 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-bitwarden-sm";
 
-  cargoHash = "sha256-JeTUX/ZUtOrnpYPChdS7EP96rirrPlMajO/ptxonN7w=";
+  cargoHash = "sha256-2I43Xf8TH1EL6hp/OgMljJwozac+dRMpeY4jCOyC2Wg=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
index f932d7d10d6f..aa83cdfb7059 100644
--- a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
+++ b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-gnome-keyring";
 
-  cargoHash = "sha256-DaEdT/E4blOM/wFwuZoEuquwMgcSmTKlHT5CtSsqJ3g=";
+  cargoHash = "sha256-puK69pWm+fCPjDgYJJKM/TDBC9/J9R1LGFxyUFYFLwg=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
index 2179c28a284e..a2f75b9b3983 100644
--- a/pkgs/by-name/ro/rosec/package.nix
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -24,7 +24,7 @@ symlinkJoin (
       owner = "jmylchreest";
       repo = "rosec";
       tag = "v${version}";
-      hash = "sha256-dlHOzUW/kH9SS/mPl+VvEetCzOY/L2qEpoYLJTCWR90=";
+      hash = "sha256-/wMNLuy64E8Ypaw7kCkig7WXfnuk9Sl6+LY8PRYWsr8=";
     };
 
     rosecPam = stdenv.mkDerivation {
@@ -50,7 +50,7 @@ symlinkJoin (
       pname = "rosec-unwrapped";
       inherit version src;
 
-      cargoHash = "sha256-X1LEL8/ntKkdRQLU+XBJ7oaDhNph2WAeVWVJ2KnzVzA=";
+      cargoHash = "sha256-Z/QGE5OgIKcJokPycSkgvfpiRHSU2nrSM8mbZTx1WYE=";
 
       nativeBuildInputs = [
         autoPatchelfHook
@@ -69,6 +69,23 @@ symlinkJoin (
       ];
 
       preCheck = ''
+        # 0.0.40 tests spawn dbus-daemon, which opens the compiled-in
+        # /etc/dbus-1/session.conf and machine-id paths. The sandbox cannot
+        # create those, so use a copy with equal-length replacements under /tmp.
+        mkdir -p /tmp/bin /tmp/dbus-1 /tmp/lib/dbus
+        cp ${dbus}/share/dbus-1/session.conf /tmp/dbus-1/session.conf
+        echo 0123456789abcdef0123456789abcdef > /tmp/machine-id
+        cp /tmp/machine-id /tmp/lib/dbus/machine-id
+        cp ${dbus}/bin/dbus-daemon /tmp/bin/dbus-daemon
+        sed -i \
+          -e 's|/etc/dbus-1/session.conf|/tmp/dbus-1/session.conf|' \
+          -e 's|/etc/machine-id|/tmp/machine-id|' \
+          -e 's|/var/lib/dbus/machine-id|/tmp/lib/dbus/machine-id|' \
+          /tmp/bin/dbus-daemon
+        export PATH="/tmp/bin:$PATH"
+        export HOME="$TMPDIR/home"
+        mkdir -p "$HOME"
+        export XDG_CACHE_HOME="$TMPDIR/cache"
         export $(dbus-launch --config-file=${dbus}/share/dbus-1/session.conf)
         # rosec-vault sidecar tests require writable xdg data directory
         export XDG_DATA_HOME=$TMPDIR/xdg-data
@@ -91,7 +108,7 @@ symlinkJoin (
   in
   {
     pname = "rosec";
-    version = "0.0.34";
+    version = "0.0.40";
 
     paths = [
       rosecCore
