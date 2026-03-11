From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware.nix: conditionally enable module aliases removed in linux v7.0
Date: Wed, 11 Mar 2026 09:29:50 +0000
Message-ID: <498782.patch.612f7343621e@nixpkgs.nixlore.dev>
In-Reply-To: <498782@nixpkgs.nixlore.dev>
References: <498782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498782/commits/612f7343621ec7ee7441d088e5080b43da948030
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
