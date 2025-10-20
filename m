From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gt: cleanup
Date: Mon, 20 Oct 2025 19:42:54 +0000
Message-ID: <453965.patch.43aaed37c2ad@nixpkgs.nixlore.dev>
In-Reply-To: <453965@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965/commits/43aaed37c2ada15eb6e2dde6c1715c579fc6674c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gt/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gt/gt/package.nix b/pkgs/by-name/gt/gt/package.nix
index 6c5d9e2c3bd9..a8e0c39290c1 100644
--- a/pkgs/by-name/gt/gt/package.nix
+++ b/pkgs/by-name/gt/gt/package.nix
@@ -3,12 +3,13 @@
   lib,
   fetchFromGitHub,
   cmake,
-  bash-completion,
   pkg-config,
   libconfig,
   asciidoc,
   libusbgx,
+  nix-update-script,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "gt";
   version = "0-unstable-2025-06-26";
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linux-usb-gadgets";
     repo = "gt";
     rev = "8ebbf3eb6fb77a53d6ace0eebf4f5debb779b576";
-    sha256 = "sha256-f/1nYnpAJ22ilWeyGtGcz9ZynL8a4UQoiKW+K/97iRI=";
+    hash = "sha256-f/1nYnpAJ22ilWeyGtGcz9ZynL8a4UQoiKW+K/97iRI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/source";
@@ -27,9 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  preConfigure = ''
-    cmakeFlagsArray+=("-DBASH_COMPLETION_COMPLETIONSDIR=$out/share/bash-completions/completions")
-  '';
+  cmakeFlags = [
+    (lib.cmakeFeature "BASH_COMPLETION_COMPLETIONSDIR" "${placeholder "out"}/share/bash-completion/completions")
+  ];
+
+  strictDeps = true;
 
   nativeBuildInputs = [
     cmake
@@ -38,14 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    bash-completion
     libconfig
     libusbgx
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
-    description = "Linux command line tool for setting up USB gadgets using configfs";
     homepage = "https://github.com/linux-usb-gadgets/gt";
+    description = "CLI tool for setting up USB gadgets using configfs";
     mainProgram = "gt";
     license = lib.licenses.asl20;
     maintainers = [ ];
