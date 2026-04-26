From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Set mmap ASLR entropy dynamically
Date: Sun, 26 Apr 2026 19:23:57 +0000
Message-ID: <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
In-Reply-To: <513771@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771/commits/89f2772cfb4a6dba13c2b26dc4ad74df092b8bc1
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related:
https://github.com/NixOS/nixpkgs/pull/510943
https://github.com/NixOS/nixpkgs/pull/513672
---
 nixos/modules/config/sysctl.nix | 45 +++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index 96bd0e961989..1d5a1487bb3d 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -66,11 +66,32 @@ in
 
   config = {
 
-    environment.etc."sysctl.d/60-nixos.conf".text = lib.concatStrings (
-      lib.mapAttrsToList (
-        n: v: lib.optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"
-      ) config.boot.kernel.sysctl
-    );
+    environment.etc = {
+      "sysctl.d/55-nixos-aslr-entropy.conf".source =
+        pkgs.runCommand "55-nixos-aslr-entropy.conf"
+          {
+            inherit (config.boot.kernelPackages.kernel) configfile;
+          }
+          ''
+            mmap_rnd_bits_max=$(grep "^CONFIG_ARCH_MMAP_RND_BITS_MAX=" $configfile | grep --only-matching "[0-9]*$")
+            if [[ -z "$mmap_rnd_bits_max" ]]; then
+              echo "Unable to determine mmap_rnd_bits_max. Check your kernel configfile is valid."
+              exit 1
+            fi
+            mmap_rnd_compat_bits_max=$(grep "^CONFIG_ARCH_MMAP_RND_COMPAT_BITS_MAX=" $configfile | grep --only-matching "[0-9]*$")
+            if [[ -z "$mmap_rnd_compat_bits_max" ]]; then
+              echo "Unable to determine mmap_rnd_compat_bits_max. Check your kernel configfile is valid."
+              exit 1
+            fi
+            echo "vm.mmap_rnd_bits=$mmap_rnd_bits_max" >> $out
+            echo "vm.mmap_rnd_compat_bits=$mmap_rnd_compat_bits_max" >> $out
+          '';
+      "sysctl.d/60-nixos.conf".text = lib.concatStrings (
+        lib.mapAttrsToList (
+          n: v: lib.optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"
+        ) config.boot.kernel.sysctl
+      );
+    };
 
     systemd.services.systemd-sysctl = {
       wantedBy = [ "multi-user.target" ];
@@ -92,20 +113,6 @@ in
       # the value below is used by default on several other distros.
       "fs.inotify.max_user_instances" = lib.mkDefault 524288;
       "fs.inotify.max_user_watches" = lib.mkDefault 524288;
-
-      # Maximise address space randomisation.
-      "vm.mmap_rnd_bits" = lib.mkMerge [
-        (lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 (
-          # Ideally, we'd want to set this to 33 on 4K pagesize
-          # kernels, but some vendor kernels e.g. linux_rpi can
-          # do a maximum of 24.
-          lib.mkDefault 24
-        ))
-        (lib.mkIf pkgs.stdenv.hostPlatform.isx86_64 (lib.mkDefault 32))
-      ];
-      "vm.mmap_rnd_compat_bits" = lib.mkIf (
-        pkgs.stdenv.hostPlatform.isx86_64 || pkgs.stdenv.hostPlatform.isAarch64
-      ) (lib.mkDefault 16);
     };
   };
 }
