From: "Marius Knaust" <mknaust@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrotpm-tools: 1.1.2 -> 2.0.0
Date: Wed, 18 Nov 2026 13:34:34 +0000
Message-ID: <589920.patch.dd637814daa0@nixpkgs.nixlore.dev>
In-Reply-To: <589920@nixpkgs.nixlore.dev>
References: <589920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589920/commits/dd637814daa024f16f9cba297e076a06475a01ec
X-GitHub-Login: mariusknaust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/NitroTPM-Tools/releases/tag/v2.0.0

nitro-tpm-attest 2.0.0 needs the kernel resource manager /dev/tpmrm0,
which the release notes mention.

As cargoSetupHook sets AWS_LC_SYS_USE_SYSTEM, aws-lc-sys 0.47 needs
aws-lc in buildInputs. Only the tests use OpenSSL directly, so move it
to checkInputs.

Signed-off-by: Marius Knaust <mknaust@amazon.com>
---
 doc/release-notes/rl-2705.section.md       |  7 +++++++
 pkgs/by-name/ni/nitrotpm-tools/package.nix | 11 +++++++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 8fbafa57b9c2..e6f4325f9fe8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -12,6 +12,13 @@
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
+- `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
+  - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
+  - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
+  - `nitro-tpm-attest` now exits with 75 instead of 1 on temporary failures, such as too little NV memory.
+
+  See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ni/nitrotpm-tools/package.nix b/pkgs/by-name/ni/nitrotpm-tools/package.nix
index ede9278bc572..e44b18f3e6c3 100644
--- a/pkgs/by-name/ni/nitrotpm-tools/package.nix
+++ b/pkgs/by-name/ni/nitrotpm-tools/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  aws-lc,
   openssl,
   tpm2-tss,
   nix-update-script,
@@ -10,26 +11,28 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nitrotpm-tools";
-  version = "1.1.2";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "NitroTPM-Tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SL0I1bMh9QmBo4aBv1ZL3M5ZaVeJ0K3kZCMStma6bG0=";
+    hash = "sha256-+1uR2c5Xv+Y7IUGGbseXnRvc5TaZdf9RYB8X0EB9ZGg=";
   };
 
-  cargoHash = "sha256-/2Lo5/CCv12PJocUYjZiRD4uBxrcKWA5RelLnU4TpcQ=";
+  cargoHash = "sha256-ZVZT/It9k3yjLKTEffN9+VjEf/JSiY+1MXjLmvkGXfc=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
-    openssl
+    aws-lc
     tpm2-tss
   ];
 
+  checkInputs = [ openssl ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
