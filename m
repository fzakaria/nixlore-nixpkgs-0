From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moxnotify: 0.1.0 -> 0.1.0-unstable-2026-05-09
Date: Sat, 16 May 2026 11:05:16 +0000
Message-ID: <520860.patch.0a9032b8c093@nixpkgs.nixlore.dev>
In-Reply-To: <520860@nixpkgs.nixlore.dev>
References: <520860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520860/commits/0a9032b8c093e136ec32111792c7e0182a08d7e5
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched git server hosts.
Resolves #518365
---
 pkgs/by-name/mo/moxnotify/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/moxnotify/package.nix b/pkgs/by-name/mo/moxnotify/package.nix
index 0b7a5927b871..f52d4c175877 100644
--- a/pkgs/by-name/mo/moxnotify/package.nix
+++ b/pkgs/by-name/mo/moxnotify/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchFromForgejo,
   pkg-config,
   clang,
   libclang,
@@ -17,25 +17,28 @@
   sqlite,
   fontconfig,
   freetype,
+  protobuf,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moxnotify";
-  version = "0.1.0";
+  version = "0.1.0-unstable-2026-05-09";
 
-  src = fetchFromGitHub {
+  src = fetchFromForgejo {
+    domain = "git.r0chd.pl";
     owner = "mox-desktop";
     repo = "moxnotify";
-    rev = "6726af08621072e0c95a147cf4ae63ea66c7e857";
-    hash = "sha256-tTgY/813WaW3K8QKbj6qwCVKOAA8zMqy97Q7Z5qA0JM=";
+    rev = "bc57c855579631fdd7dd755c8918827fc8405fdd";
+    hash = "sha256-N6pYVU2LPC7Kc9y6gPc+rrWSvXEYJXN/NoCXmzY3uJg=";
   };
 
-  cargoHash = "sha256-o2YyPa7bX9585lsicJjhj1xJ1jMdU5mlxbEn/6zSy8U=";
+  cargoHash = "sha256-de6gM296GMbEntIbsTrQJQWK1SQiZCN8hBS+dqtQJqA=";
 
   nativeBuildInputs = [
     pkg-config
     clang
     makeWrapper
+    protobuf
   ];
 
   buildInputs = [
@@ -65,10 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Install both binaries with proper names
   postInstall = ''
-    # Rename binaries to have more descriptive names
-    mv $out/bin/daemon $out/bin/moxnotify
-    mv $out/bin/ctl $out/bin/moxctl
-
     # Install D-Bus service file
     mkdir -p $out/share/dbus-1/services
     substitute ${finalAttrs.src}/pl.mox.notify.service.in $out/share/dbus-1/services/pl.mox.notify.service \
@@ -99,6 +98,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ logger ];
     platforms = lib.platforms.linux; # Wayland-specific, Linux only
-    mainProgram = "moxnotify";
+    mainProgram = "client";
   };
 })
