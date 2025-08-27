From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos/all-hardware.nix: conditionally enable module aliases removed in linux v7.0
Date: Wed, 27 Aug 2025 08:50:22 +0000
Message-ID: <437452.patch.a2061607a477@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/a2061607a477b3f8308404022d996dd6882c6f48
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 612f7343621ec7ee7441d088e5080b43da948030)
---
 nixos/modules/hardware/all-hardware.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 7e67cd7d43fe..b8e364e430d1 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -60,7 +60,6 @@ in
       "pata_oldpiix"
       "pata_pcmcia"
       "pata_pdc2027x"
-      "pata_qdi"
       "pata_rz1000"
       "pata_serverworks"
       "pata_sil680"
@@ -68,7 +67,6 @@ in
       "pata_sl82c105"
       "pata_triflex"
       "pata_via"
-      "pata_winbond"
 
       # SCSI support (incomplete).
       "3w-9xxx"
@@ -106,7 +104,11 @@ in
       "vmxnet3"
       "vsock"
     ]
-    ++ lib.optional platform.isx86 "vmw_balloon"
+    ++ lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "7.0") [
+      "pata_qdi"
+      "pata_winbond"
+    ]
+    ++ lib.optionals platform.isx86 [ "vmw_balloon" ]
     ++ lib.optionals (pkgs.stdenv.hostPlatform.isi686 || pkgs.stdenv.hostPlatform.isx86_64) [
       "vmw_vmci"
       "vmwgfx"
