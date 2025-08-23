From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] makeModulesClosure: Document arguments
Date: Sat, 23 Aug 2025 22:41:55 +0000
Message-ID: <436304.patch.19d62cb8a38c@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304/commits/19d62cb8a38ca0c34d37fb692a7b88dbd02742b8
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 pkgs/build-support/kernel/modules-closure.nix | 15 +++++++++++++--
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index 611c01abe018..4b7b3866d684 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -5,12 +5,23 @@
 
 {
   stdenvNoCC,
+  kmod,
+  nukeReferences,
+
+  # Public API arguments
+
+  # A build output with `lib/modules` from which `rootModules` will be picked.
+  # NOTE: Do not use a NixOS kernel package!
+  # The NixOS kernel packages expose their modules in a split output (`modules`).
   kernel,
+  # A build output with `lib/firmware/` from which `extraFirmwarePaths` will be picked.
   firmware,
-  nukeReferences,
+  # Modules that are required (unless allowMissing is used) to be added in the closure.
+  # Their dependencies will also be added.
   rootModules,
-  kmod,
+  # When `true`, missing modules won't fail the build.
   allowMissing ? false,
+  # A list of firmware paths to be included in the closure.
   extraFirmwarePaths ? [ ],
 }:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c60ad7b5884..723cabd009a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -760,6 +760,7 @@ with pkgs;
   compressFirmwareZstd = callPackage ../build-support/kernel/compress-firmware.nix { type = "zstd"; };
 
   makeModulesClosure =
+    # Arguments documentation in `../build-support/kernel/modules-closure.nix`.
     {
       kernel,
       firmware,
