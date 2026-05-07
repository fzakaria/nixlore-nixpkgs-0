From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: enable gfxstream cargo feature
Date: Thu, 07 May 2026 04:10:43 +0000
Message-ID: <517528.patch.0ccecfaccbe7@nixpkgs.nixlore.dev>
In-Reply-To: <517528@nixpkgs.nixlore.dev>
References: <517528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517528/commits/0ccecfaccbe7dd8dacc39a6072d8f32b23893da3
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the rutabaga gfxstream backend so guests can use the gfxstream
context type for Vulkan, alongside the existing virgl_renderer
backend used for OpenGL/GLES.

The gfxstream and aemu pkg-config dependencies that rutabaga's
build.rs probes are already packaged in nixpkgs; this just wires
them into crosvm's buildInputs and adds "gfxstream" to
buildFeatures.
---
 pkgs/by-name/cr/crosvm/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index b89bec8754bd..ef9872ecf92f 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -6,6 +6,8 @@
   protobuf,
   python3,
   wayland-scanner,
+  aemu,
+  gfxstream,
   libcap,
   libdrm,
   libepoxy,
@@ -43,6 +45,8 @@ rustPlatform.buildRustPackage {
   ];
 
   buildInputs = [
+    aemu
+    gfxstream
     libcap
     libdrm
     libepoxy
@@ -59,7 +63,10 @@ rustPlatform.buildRustPackage {
   CROSVM_USE_SYSTEM_MINIGBM = true;
   CROSVM_USE_SYSTEM_VIRGLRENDERER = true;
 
-  buildFeatures = [ "virgl_renderer" ];
+  buildFeatures = [
+    "virgl_renderer"
+    "gfxstream"
+  ];
 
   passthru = {
     updateScript = writeShellScript "update-crosvm.sh" ''
