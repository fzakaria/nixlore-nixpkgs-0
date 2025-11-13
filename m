From: "Derek Ditch" <dcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: split xdg files into their own outputs
Date: Thu, 13 Nov 2025 20:05:01 +0000
Message-ID: <461350.patch.d6a56aaeca43@nixpkgs.nixlore.dev>
In-Reply-To: <461350@nixpkgs.nixlore.dev>
References: <461350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461350/commits/d6a56aaeca43d47e60c255a8d467ebc0d7e794c0
X-GitHub-Login: dcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves the systemd service, dbus service, desktop entry,
and metainfo files to their own dedicated outputs for better modularity and to follow nixpkgs conventions. I needed this to override the specified exe to use nixGL
on home-manager.
---
 pkgs/by-name/gh/ghostty/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 3c7ad6786dde..b5526c3d5fba 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -23,7 +23,6 @@
   versionCheckHook,
   wrapGAppsHook4,
   zig_0_14,
-
   # Usually you would override `zig.hook` with this, but we do that internally
   # since upstream recommends a non-default level
   # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/PACKAGING.md#build-options
@@ -46,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     "shell_integration"
     "terminfo"
     "vim"
+    "systemd"
+    "dbus_1"
+    "desktop"
+    "metainfo"
   ];
 
   src = fetchFromGitHub {
@@ -144,6 +147,20 @@ stdenv.mkDerivation (finalAttrs: {
 
 
     remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
+
+    # Move xdg files to their own outputs
+    if [ -d "$out/share/systemd" ]; then
+      moveToOutput share/systemd $systemd
+    fi
+    if [ -d "$out/share/dbus-1" ]; then
+      moveToOutput share/dbus-1 $dbus_1
+    fi
+    if [ -d "$out/share/applications" ]; then
+      moveToOutput share/applications $desktop
+    fi
+    if [ -d "$out/share/metainfo" ]; then
+      moveToOutput share/metainfo $metainfo
+    fi
   '';
 
   nativeInstallCheckInputs = [
