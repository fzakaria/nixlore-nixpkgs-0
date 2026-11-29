From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorch-bin: modernize
Date: Sun, 29 Nov 2026 00:37:45 +0000
Message-ID: <594815.patch.9e8ec973f566@nixpkgs.nixlore.dev>
In-Reply-To: <594815@nixpkgs.nixlore.dev>
References: <594815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594815/commits/9e8ec973f5668bf8d08d010e9f03202fbeec36b2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libtorch-bin/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorch-bin/package.nix b/pkgs/by-name/li/libtorch-bin/package.nix
index cc6d362619be..2d40f0e40754 100644
--- a/pkgs/by-name/li/libtorch-bin/package.nix
+++ b/pkgs/by-name/li/libtorch-bin/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation {
   inherit version;
   pname = "libtorch";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip srcs."${stdenv.hostPlatform.system}-${device}" or unavailable;
 
   nativeBuildInputs =
@@ -60,11 +63,11 @@ stdenv.mkDerivation {
 
     # Fix up library paths for split outputs
     substituteInPlace $dev/share/cmake/Torch/TorchConfig.cmake \
-      --replace \''${TORCH_INSTALL_PREFIX}/lib "$out/lib" \
+      --replace-fail \''${TORCH_INSTALL_PREFIX}/lib "$out/lib" \
 
     substituteInPlace \
       $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
-      --replace \''${_IMPORT_PREFIX}/lib "$out/lib"
+      --replace-fail \''${_IMPORT_PREFIX}/lib "$out/lib"
   '';
 
   postFixup =
