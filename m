From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/incus: adapt apparmor rules
Date: Fri, 16 Oct 2026 15:43:19 +0000
Message-ID: <574882.patch.1efc9519d914@nixpkgs.nixlore.dev>
In-Reply-To: <574882@nixpkgs.nixlore.dev>
References: <574882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574882/commits/1efc9519d9147ebdbbe1107ea04470be64e3f0f6
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index fae12c3714d2..e66f6ad87bd2 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -402,15 +402,18 @@ in
       includes."abstractions/base" = ''
         # Allow incusd's various AA profiles to load dynamic libraries from Nix store
         # https://discuss.linuxcontainers.org/t/creating-new-containers-vms-blocked-by-apparmor-on-nixos/21908/6
-        mr /nix/store/*/lib/*.so*,
+        mr /nix/store/*/lib/**.so*,
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules,
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules.d/,
         r ${pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules.d/gconv-modules-extra.conf,
 
+        r /nix/store/*-etc-os-release,
+
         # Support use of VM instance
         mrix ${pkgs.qemu_kvm}/bin/*,
-        k ${OVMF2MB.fd}/FV/*.fd,
-        k ${pkgs.OVMFFull.fd}/FV/*.fd,
+        r ${pkgs.qemu_kvm}/share/qemu/**,
+        rk ${OVMF2MB.fd}/FV/*.fd,
+        rk ${pkgs.OVMFFull.fd}/FV/*.fd,
       ''
       + lib.optionalString pkgs.stdenv.hostPlatform.isx86_64 ''
         k ${pkgs.seabios-qemu}/share/seabios/bios.bin,
