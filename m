From: "Val Packett" <val@invisiblethingslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: enable amdgpu-virtio (native context) support
Date: Fri, 28 Nov 2025 07:22:18 +0000
Message-ID: <465865.patch.38bf6e53a021@nixpkgs.nixlore.dev>
In-Reply-To: <465865@nixpkgs.nixlore.dev>
References: <465865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465865/commits/38bf6e53a021eca9fabfdcf13de1f5d6191bffff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #441300

(cherry picked from commit d9f16a2f590aeaffc19fcd8c47f33fd767d83931)
---
 pkgs/development/libraries/mesa/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 31b284c3cc49..ffda0f7b8092 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -217,6 +217,10 @@ stdenv.mkDerivation {
     # is ignored when freedreno is not being built.
     (lib.mesonOption "freedreno-kmds" "msm,kgsl,virtio,wsl")
 
+    # Enable virtio-gpu kernel mode driver (native context) support for amdgpu as well.
+    # This option is ignored when RadeonSI/RADV are not being built.
+    (lib.mesonBool "amdgpu-virtio" true)
+
     # Required for OpenCL
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
