From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosec: 0.0.28 -> 0.0.34
Date: Sun, 23 Aug 2026 08:59:58 +0000
Message-ID: <555684.patch.61921eada92f@nixpkgs.nixlore.dev>
In-Reply-To: <555684@nixpkgs.nixlore.dev>
References: <555684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555684/commits/61921eada92fa4a722411dcfc01c50fdc1e0a617
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jmylchreest/rosec/releases/tag/v0.0.34

Fixes:
- Adds a writable xdg-data directory for tests.
---
 pkgs/by-name/ro/rosec-bitwarden-pm/package.nix  | 2 +-
 pkgs/by-name/ro/rosec-bitwarden-sm/package.nix  | 2 +-
 pkgs/by-name/ro/rosec-gnome-keyring/package.nix | 2 +-
 pkgs/by-name/ro/rosec/package.nix               | 8 +++++---
 4 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
index a9431c519d73..6a70da1aef62 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-bitwarden-pm";
 
-  cargoHash = "sha256-hNeCZPclwz2WMKnHsECBL0TduqkWsYhadEfsw54lGBg=";
+  cargoHash = "sha256-TAP1G0QJGg3w0lKCUHTsfVvwON7nSlcM4jhtIB+WByQ=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
index c30a64efea13..80e8492abcc7 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-bitwarden-sm";
 
-  cargoHash = "sha256-E4xxxK+7LEyYh7QtLnN8bHYwb2I9DQ7t4Inxbu72Fq4=";
+  cargoHash = "sha256-JeTUX/ZUtOrnpYPChdS7EP96rirrPlMajO/ptxonN7w=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
index 7a5d5f39caa8..f932d7d10d6f 100644
--- a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
+++ b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   sourceRoot = "${src.name}/rosec-gnome-keyring";
 
-  cargoHash = "sha256-gkbD1N4veXhETwc5uzL/eq7a6naGq6suqJOAp53suFI=";
+  cargoHash = "sha256-DaEdT/E4blOM/wFwuZoEuquwMgcSmTKlHT5CtSsqJ3g=";
 
   env.RUSTFLAGS = "-C linker=wasm-ld";
   nativeBuildInputs = [ lld ];
diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
index 1eeb7470ede8..745f65b10615 100644
--- a/pkgs/by-name/ro/rosec/package.nix
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -22,7 +22,7 @@ symlinkJoin (
       owner = "jmylchreest";
       repo = "rosec";
       tag = "v${version}";
-      hash = "sha256-qs6WjgiK2AFhGlbsl85fEmVaWr/aw5pOIaKw68rsLZ0=";
+      hash = "sha256-dlHOzUW/kH9SS/mPl+VvEetCzOY/L2qEpoYLJTCWR90=";
     };
 
     rosecPam = stdenv.mkDerivation {
@@ -48,7 +48,7 @@ symlinkJoin (
       pname = "rosec-unwrapped";
       inherit version src;
 
-      cargoHash = "sha256-kE3qpdQGvXtjlospxSeoyPIUNyioLq5Ao5y94yIsjMs=";
+      cargoHash = "sha256-X1LEL8/ntKkdRQLU+XBJ7oaDhNph2WAeVWVJ2KnzVzA=";
 
       nativeBuildInputs = [
         autoPatchelfHook
@@ -66,6 +66,8 @@ symlinkJoin (
 
       preCheck = ''
         export $(dbus-launch --config-file=${dbus}/share/dbus-1/session.conf)
+        # rosec-vault sidecar tests require writable xdg data directory
+        export XDG_DATA_HOME=$TMPDIR/xdg-data
       '';
 
       postInstall = ''
@@ -85,7 +87,7 @@ symlinkJoin (
   in
   {
     pname = "rosec";
-    version = "0.0.28";
+    version = "0.0.34";
 
     paths = [
       rosecCore
