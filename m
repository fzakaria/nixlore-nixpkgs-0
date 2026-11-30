From: "Daniel Berendeev" <me@danber.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hp-unified-linux-driver, samsung-unified-linux-driver: add passthru
Date: Mon, 30 Nov 2026 09:26:37 +0000
Message-ID: <595480.patch.b0f8f0c22a03@nixpkgs.nixlore.dev>
In-Reply-To: <595480@nixpkgs.nixlore.dev>
References: <595480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595480/commits/b0f8f0c22a03b14217d95ec06703b794fa1f23e3
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add passthru for sane, 76e1f33 introduced a new way to build sane config
---
 pkgs/by-name/hp/hp-unified-linux-driver/package.nix  | 12 ++++++++++++
 .../samsung-unified-linux-driver_1_00_36/package.nix |  2 ++
 .../samsung-unified-linux-driver_1_00_37/package.nix |  2 ++
 .../samsung-unified-linux-driver_4_01_17/package.nix |  2 ++
 4 files changed, 18 insertions(+)

diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
index be09e097882b..b03fa46127c1 100644
--- a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
+++ b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
@@ -1,3 +1,12 @@
+# This driver supports
+# - HP Color Laser 15x Series
+# - HP Color Laser 17x Series
+# - HP Laser 10x Series
+# - HP Laser MFP 13x Series
+# These HP printers are actually Samsung printers, that were rebranded after acquisition of printer
+# business from Samsung by HP. They didn't bother to deeply change internal naming, so despite being
+# branded HP, naming here closely resembles Samsung driver, and the printer series enumerated above
+# are not supported by HPLIP.
 {
   lib,
   stdenv,
@@ -137,6 +146,9 @@ stdenv.mkDerivation {
     "smfpnetdiscovery"
   ];
 
+  # Reason for this strange naming is explained in the opening comment
+  passthru.saneBackendNames = [ "smfp" ];
+
   meta = {
     description = "Drivers for HP printers that are actually Samsung printers";
     homepage = "http://www.hp.com/";
diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
index 22928f9e13a0..18bfaf5c5c32 100644
--- a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
+++ b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix
@@ -112,6 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
   # we did this in prefixup already
   dontPatchELF = true;
 
+  passthru.saneBackendNames = [ "smfp" ];
+
   meta = {
     description = "Unified Linux Driver for Samsung printers and scanners";
     homepage = "http://www.bchemnet.com/suldr";
diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
index ce5cd59a1096..145230c8ebb0 100644
--- a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
+++ b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   # we did this in prefixup already
   dontPatchELF = true;
 
+  passthru.saneBackendNames = [ "smfp" ];
+
   meta = {
     description = "Unified Linux Driver for Samsung printers and scanners";
     homepage = "http://www.bchemnet.com/suldr";
diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_4_01_17/package.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_4_01_17/package.nix
index c5a6c0a41476..84b00cfd3dbc 100644
--- a/pkgs/by-name/sa/samsung-unified-linux-driver_4_01_17/package.nix
+++ b/pkgs/by-name/sa/samsung-unified-linux-driver_4_01_17/package.nix
@@ -92,6 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
     "rastertospl"
   ];
 
+  passthru.saneBackendNames = [ "smfp" ];
+
   meta = {
     description = "Samsung's Linux printing drivers; includes binaries without source code";
     homepage = "http://www.samsung.com/";
