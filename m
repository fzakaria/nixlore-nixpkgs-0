From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lvm2: move function args into default.nix
Date: Sun, 22 Nov 2026 21:45:56 +0000
Message-ID: <591869.patch.4b3ec3bab869@nixpkgs.nixlore.dev>
In-Reply-To: <591869@nixpkgs.nixlore.dev>
References: <591869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591869/commits/4b3ec3bab869cfe05b3de0acae6609f5a0c5e887
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/common.nix | 7 +++++--
 pkgs/top-level/all-packages.nix        | 7 +------
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 5a9c206950cb..c1cecd54c6ba 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -19,7 +19,10 @@
   onlyLib ? stdenv.hostPlatform.isStatic,
   # Otherwise we have an infinite recursion during static compilation
   enableUtilLinux ? !stdenv.hostPlatform.isStatic,
-  util-linux,
+  # break the cyclic dependency:
+  # util-linux (non-minimal) depends (optionally, but on by default) on systemd,
+  # systemd (optionally, but on by default) on cryptsetup and cryptsetup depends on lvm2
+  util-linuxMinimal,
   enableVDO ? false,
   vdo,
   enableMdadm ? false,
@@ -135,7 +138,7 @@ stdenv.mkDerivation rec {
       in
       {
         inherit coreutils;
-        util_linux = optionalTool enableUtilLinux util-linux;
+        util_linux = optionalTool enableUtilLinux util-linuxMinimal;
         mdadm = optionalTool enableMdadm mdadm;
         multipath_tools = optionalTool enableMultipath multipath-tools;
         vdo = optionalTool enableVDO vdo;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..ddfedb5435fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7215,12 +7215,7 @@ with pkgs;
 
   kmod = callPackage ../os-specific/linux/kmod { };
 
-  lvm2 = callPackage ../os-specific/linux/lvm2/2_03.nix {
-    # break the cyclic dependency:
-    # util-linux (non-minimal) depends (optionally, but on by default) on systemd,
-    # systemd (optionally, but on by default) on cryptsetup and cryptsetup depends on lvm2
-    util-linux = util-linuxMinimal;
-  };
+  lvm2 = callPackage ../os-specific/linux/lvm2/2_03.nix { };
 
   lvm2_dmeventd = lvm2.override {
     enableDmeventd = true;
