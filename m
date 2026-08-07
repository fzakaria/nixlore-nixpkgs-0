From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinnacle: install shell completions
Date: Fri, 07 Aug 2026 03:21:35 +0000
Message-ID: <550078.patch.99e5639bf715@nixpkgs.nixlore.dev>
In-Reply-To: <550078@nixpkgs.nixlore.dev>
References: <550078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550078/commits/99e5639bf71535f9e97755ccd40c4a6bb0429a1c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinnacle/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
index 8c944589fd22..ca86080c1177 100644
--- a/pkgs/by-name/pi/pinnacle/package.nix
+++ b/pkgs/by-name/pi/pinnacle/package.nix
@@ -1,5 +1,6 @@
 {
   rustPlatform,
+  stdenv,
   lib,
   pkg-config,
   wayland,
@@ -22,11 +23,13 @@
   callPackage,
   libglvnd,
   autoPatchelfHook,
+  installShellFiles,
   libxcursor,
   libxi,
   libxrandr,
   libx11,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 let
   version = "0.2.4";
@@ -121,6 +124,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     makeWrapper
     autoPatchelfHook
+    installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
   checkFeatures = [ "testing" ];
@@ -155,6 +160,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p $out/share/xdg-desktop-portal
     install -m644 ./resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-portals.conf
     install -m644 ./resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-uwsm-portals.conf
+  ''
+  + lib.optionalString (stdenv.hostPlatform.canExecute stdenv.buildPlatform) ''
+    installShellCompletion --cmd pinnacle \
+      --bash <($out/bin/pinnacle gen-completions --shell bash) \
+      --fish <($out/bin/pinnacle gen-completions --shell fish) \
+      --zsh <($out/bin/pinnacle gen-completions --shell zsh)
   '';
 
   runtimeDependencies = [
