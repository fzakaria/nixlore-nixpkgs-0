From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] fixup! pick seabios changes from https://github.com/NixOS/nixpkgs/pull/341429
Date: Wed, 11 Sep 2024 15:55:53 +0000
Message-ID: <341215.patch.4d5b1f5aab5a@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/4d5b1f5aab5a2538980a1f5229ad70134b80e40e
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/generic/default.nix | 2 +-
 pkgs/by-name/qu/qubes-seabios/package.nix                | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index 5b19f13ec479..b64a37aa08b1 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -392,7 +392,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
 
-    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
+    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios.firmware}"
     ++ lib.lists.optional (!withInternalSeaBIOS && !withSeaBIOS) "--disable-seabios"
 
     ++ lib.lists.optional withOVMF "--with-system-ovmf=${OVMF.firmware}"
diff --git a/pkgs/by-name/qu/qubes-seabios/package.nix b/pkgs/by-name/qu/qubes-seabios/package.nix
index 56ee2c823285..f5256e8b536c 100644
--- a/pkgs/by-name/qu/qubes-seabios/package.nix
+++ b/pkgs/by-name/qu/qubes-seabios/package.nix
@@ -56,7 +56,7 @@ let
   seavgabioses = concatStringsSep "," (map mkVgaBios ["bochs-display" "cirrus" "isavga" "qxl" "stdvga" "ramfb" "vmware" "virtio" "ati"]);
 
 in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   name = "qubes-seabios";
   inherit version;
   unpackPhase = "true";
@@ -65,4 +65,6 @@ stdenvNoCC.mkDerivation {
     cp {${seabioses}}/*.bin $out/share/seabios
     cp {${seavgabioses}}/*.bin $out/share/seavgabios
   '';
-}
+
+  passthru.firmware = "${finalAttrs.finalPackage}/share/seabios/bios-256k.bin";
+})
