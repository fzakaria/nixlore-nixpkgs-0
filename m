From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11: don't define kernel modules when building libs only
Date: Sun, 03 May 2026 07:13:45 +0000
Message-ID: <516050.patch.1eb834a2e1cd@nixpkgs.nixlore.dev>
In-Reply-To: <516050@nixpkgs.nixlore.dev>
References: <516050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516050/commits/1eb834a2e1cd339522bd294e227db1afcec9b2e7
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 606a6e715cc1..e6c1595ae572 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -246,13 +246,17 @@ stdenv.mkDerivation (finalAttrs: {
         );
     in
     {
-      mod = callPackage ./kernel-modules.nix {
-        open = false;
-        nvidia_x11 = finalAttrs.finalPackage;
-        # build files already patched when building the main package, so no need to patch them again
-        patches = [ ];
-        inherit broken;
-      };
+      mod =
+        if !libsOnly then
+          callPackage ./kernel-modules.nix {
+            open = false;
+            nvidia_x11 = finalAttrs.finalPackage;
+            # build files already patched when building the main package, so no need to patch them again
+            patches = [ ];
+            inherit broken;
+          }
+        else
+          { };
       open = lib.mapNullable (
         hash:
         callPackage ./kernel-modules.nix {
