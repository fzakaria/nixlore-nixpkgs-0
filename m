From: "moversity" <148445403+moversity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs_2_4: patch for pre-5.14-kernel compat
Date: Wed, 13 May 2026 01:11:15 +0000
Message-ID: <519604.patch.e6fd6dfbefdb@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604/commits/e6fd6dfbefdbf9641318b11cc8b711055b0af0bd
X-GitHub-Login: moversity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs 2.4.2 breaks pre-5.14 kernel compatibility by using the vfs_parse_fs_param_source function. This commit replaces its call by patching on a fixing zfs commit: https://github.com/openzfs/zfs/commit/6f5ee6c173feb7abbda3c2a73cb17b3e5a182779 . It is already merged in zfs but will not be in a new release for a while: https://github.com/openzfs/zfs/pull/18529
---
 pkgs/os-specific/linux/zfs/2_4.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index 5752d198e755..ba485d5724a1 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -3,7 +3,7 @@
   lib,
   nixosTests,
   stdenv,
-  fetchpatch,
+  fetchpatch2,
   ...
 }@args:
 
@@ -25,6 +25,13 @@ callPackage ./generic.nix args {
     inherit (nixosTests.zfs) installer;
   };
 
+  extraPatches = [
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/58c8dc5f6926eb96903a3f38b141e8998ef9261b.diff";
+      sha256 = "sha256-ZEhexjy+yWX0CkztdcZva6depjMoqYasClfW4lppZBA=";
+    })
+  ];
+
   maintainers = with lib.maintainers; [
     adamcstephens
     amarshall
