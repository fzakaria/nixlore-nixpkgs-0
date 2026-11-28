From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{initrd-openvpn,incus}: guard glibc-specific paths
Date: Sat, 28 Nov 2026 14:14:45 +0000
Message-ID: <594581.patch.c44c318d63d8@nixpkgs.nixlore.dev>
In-Reply-To: <594581@nixpkgs.nixlore.dev>
References: <594581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594581/commits/c44c318d63d8e83e5cb0d210e7f81fefd17cb79d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-openvpn.nix | 4 +++-
 nixos/modules/virtualisation/incus.nix       | 4 ++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index d221a2c85827..8ff1f3e3c48f 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -58,10 +58,12 @@ in
     ];
 
     # Add openvpn and ip binaries to the initrd
-    # The shared libraries are required for DNS resolution
+    # On glibc, the shared libraries are required for DNS resolution
     boot.initrd.systemd.storePaths = [
       "${pkgs.openvpn}/bin/openvpn"
       "${pkgs.iproute2}/bin/ip"
+    ]
+    ++ optionals (pkgs.stdenv.hostPlatform.libc == "glibc") [
       "${pkgs.glibc}/lib/libresolv.so.2"
       "${pkgs.glibc}/lib/libnss_dns.so.2"
     ];
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index e66f6ad87bd2..dcd8ad79bc53 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -403,9 +403,13 @@ in
         # Allow incusd's various AA profiles to load dynamic libraries from Nix store
         # https://discuss.linuxcontainers.org/t/creating-new-containers-vms-blocked-by-apparmor-on-nixos/21908/6
         mr /nix/store/*/lib/**.so*,
+      ''
+      + lib.optionalString (pkgs.stdenv.hostPlatform.libc == "glibc") ''
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules,
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules.d/,
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules.d/gconv-modules-extra.conf,
+      ''
+      + ''
 
         r /nix/store/*-etc-os-release,
 
