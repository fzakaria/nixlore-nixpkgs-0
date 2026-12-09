From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libvirt: use --replace-fail in postPatch / preConfigure
Date: Wed, 09 Dec 2026 22:30:08 +0000
Message-ID: <600058.patch.f3e5ac5f004c@nixpkgs.nixlore.dev>
In-Reply-To: <600058@nixpkgs.nixlore.dev>
References: <600058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600058/commits/f3e5ac5f004c1ce9ec16bd58a49b6bc10a1ca9d1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 5840f2db2906..68845e0172e5 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -268,15 +268,15 @@ stdenv.mkDerivation rec {
       # the path to qemu-kvm will be stored in VM's .xml and .save files
       # do not use "''${qemu_kvm}/bin/qemu-kvm" to avoid bound VMs to particular qemu derivations
       substituteInPlace src/lxc/lxc_conf.c \
-        --replace 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
+        --replace-fail 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
 
       substituteInPlace build-aux/meson.build \
-        --replace "gsed" "sed" \
-        --replace "gmake" "make" \
-        --replace "ggrep" "grep"
+        --replace-fail "gsed" "sed" \
+        --replace-fail "gmake" "make" \
+        --replace-fail "ggrep" "grep"
 
       substituteInPlace src/util/virpci.c \
-         --replace '/lib/modules' '${
+         --replace-fail '/lib/modules' '${
            if isLinux then "/run/booted-system/kernel-modules" else ""
          }/lib/modules'
 
