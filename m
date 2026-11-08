From: "Daniel Carosone" <dan@geek.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: use native aws-lc, zstd
Date: Sun, 08 Nov 2026 22:35:36 +0000
Message-ID: <585155.patch.8916fddd5dd2@nixpkgs.nixlore.dev>
In-Reply-To: <585155@nixpkgs.nixlore.dev>
References: <585155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585155/commits/8916fddd5dd2800fef66d93296277adca23bf73d
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see tracking issues #570944 #570938.

Hydra tripped over aws-lc https://hydra.nixos.org/build/352698209/step/1
My local build tripped over zstd first, I guess the race to fail
---
 pkgs/by-name/ru/rustic/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 7f7b27bc8319..26897583e584 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -7,6 +7,9 @@
   nix-update-script,
   tzdata,
   fuse3,
+  aws-lc,
+  zstd,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,9 +28,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "mount" ];
   checkFeatures = lib.subtractLists [ "mount" ] finalAttrs.buildFeatures; # we do not want `mount` during unit tests because it breaks rustic's test snapshots
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ fuse3 ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    fuse3
+    aws-lc
+    zstd
+  ];
 
   nativeCheckInputs = [ tzdata ];
 
