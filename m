From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvtop: modernize
Date: Thu, 27 Aug 2026 12:33:58 +0000
Message-ID: <557037.patch.4d4304cd5718@nixpkgs.nixlore.dev>
In-Reply-To: <557037@nixpkgs.nixlore.dev>
References: <557037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557037/commits/4d4304cd5718e82b9b1e2fc5afd769390b2bf475
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable strictDeps, __structuredAttrs, add versionCheckHook

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/tools/system/nvtop/build-nvtop.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 0063e1e4a086..86f194d97c55 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -7,7 +7,7 @@
   cudaPackages,
   libdrm,
   ncurses,
-  testers,
+  versionCheckHook,
   udev,
   addDriverRunpath,
   amd ? false,
@@ -44,12 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nvtop";
   version = "3.3.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # between generation of multiple update PRs for each package flavor and manual updates I choose manual updates
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "Syllo";
     repo = "nvtop";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-w3g/9VbZz1qrEMaBBHEf9Y93z0vo8LbWnENL2wEEaSw=";
   };
 
@@ -96,13 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/Syllo/nvtop/commit/33ec008e26a00227a666ccb11321e9971a50daf8
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  passthru = {
-    tests.version = testers.testVersion {
-      inherit (finalAttrs) version;
-      package = finalAttrs.finalPackage;
-      command = "nvtop --version";
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "htop-like task monitor for AMD, Adreno, Intel and NVIDIA GPUs";
