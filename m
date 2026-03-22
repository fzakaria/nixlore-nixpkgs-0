From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bundle: restrict squashfsTools reference to Linux
Date: Sun, 22 Mar 2026 19:06:35 +0000
Message-ID: <502281.patch.c75583f32f06@nixpkgs.nixlore.dev>
In-Reply-To: <502281@nixpkgs.nixlore.dev>
References: <502281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502281/commits/c75583f32f06bdbe7e48b2065186f255bfb4b608
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are only needed to build appimages, which only exist on Linux.
---
 pkgs/by-name/ca/cargo-bundle/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 54eb345f941b..40ef02df4a62 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -8,7 +8,7 @@
   wayland,
   openssl,
   squashfsTools,
-  makeWrapper,
+  makeBinaryWrapper,
   versionCheckHook,
   nix-update-script,
 }:
@@ -28,7 +28,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -37,7 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  postFixup = ''
+  # squashfs tools are needed to build appimages for Linux
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/cargo-bundle \
       --prefix PATH : ${lib.makeBinPath [ squashfsTools ]}
   '';
