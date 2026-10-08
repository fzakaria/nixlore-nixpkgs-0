From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] netbox: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:54 +0000
Message-ID: <571869.patch.a9dd9c76a00a@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/a9dd9c76a00ae7b72b37482ffd79bad04896d251
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/package.nix                              | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix   | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix           | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix  | 1 -
 pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix  | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix      | 2 --
 .../by-name/ne/netbox/plugins/netbox-custom-objects/package.nix | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix    | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix           | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix     | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix         | 1 -
 .../ne/netbox/plugins/netbox-floorplan-plugin/package.nix       | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix           | 1 -
 .../netbox/plugins/netbox-interface-synchronization/package.nix | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix     | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix     | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix         | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix       | 1 -
 .../ne/netbox/plugins/netbox-peering-manager/package.nix        | 1 -
 .../ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix   | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix        | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix  | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix   | 1 -
 pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix       | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix       | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix      | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix         | 1 -
 .../by-name/ne/netbox/plugins/netbox-topology-views/package.nix | 2 --
 pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix           | 1 -
 31 files changed, 54 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 8239843cd53c..d9c3af22f56e 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -17,8 +17,6 @@ let
   extraBuildInputs = plugins py.pkgs;
 in
 py.pkgs.buildPythonApplication (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox";
   version = "4.7.1";
   pyproject = false;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
index bf16492b7369..a7fbcb1cbed5 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
@@ -9,8 +9,6 @@
   netaddr,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-attachments";
   version = "12.0.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
index 34623ed13d73..d48918b013cd 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-bgp";
   version = "0.20.1";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix
index 0df2c8b9bebb..7b78d2463245 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix
@@ -10,7 +10,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-cable-labels";
   version = "0.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
index 426769e39710..4106502b5397 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
@@ -12,8 +12,6 @@ let
   inherit (netboxPlugins) netbox-napalm-plugin;
 in
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-config-backup";
   version = "2.2.2";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
index 8fb8565f6e3d..d36000b136ba 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
@@ -5,8 +5,6 @@
   setuptools,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-contextmenus";
   version = "1.4.14";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
index 0bdb29605ab3..a50e16fd4c74 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
@@ -10,8 +10,6 @@
   netaddr,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-contract";
   version = "2.5.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
index 02a4c217bdcd..ff9a37c25fe3 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-custom-objects";
   version = "0.7.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
index 79e4bfadc6af..f9211aa2fe2e 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-data-flows";
   version = "1.5.4";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
index cfc49a794839..f85a5a169ce4 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
@@ -6,8 +6,6 @@
   dnspython,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-plugin-dns";
   version = "1.7.3";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
index c57ff4dcaaa6..f78eaa71fe1f 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
@@ -8,8 +8,6 @@
   netbox,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-documents";
   version = "0.8.5";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix
index 443cfcd8acd4..73621e7461da 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-facts";
   version = "0.1.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
index ee15b3fe9501..25599b1b2703 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
@@ -9,8 +9,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-floorplan-plugin";
   version = "0.9.2";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
index 1272ea8dbadf..5f96b07fc843 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
@@ -10,7 +10,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-fms";
   version = "0.5.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
index c736e9605b24..e42bc91419da 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
@@ -19,8 +19,6 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-interface-synchronization";
   version = "4.5.8";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
index b1420d163cfd..14714ab6c651 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-inventory";
   version = "2.6.1";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
index a2b9e442e78f..6aafccfea230 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
@@ -8,8 +8,6 @@
   django-polymorphic,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-lifecycle";
   version = "1.1.10";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
index 83d38b775256..2140f390b794 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
@@ -8,8 +8,6 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-lists";
   version = "4.0.4";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
index d40f09a9d3ba..78bef8de6823 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
@@ -9,8 +9,6 @@
   django,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-napalm-plugin";
   version = "0.3.7";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
index 076d06c227cb..202ac108aff2 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-notices";
   version = "1.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
index 8248fa92c48b..a683de90302a 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
@@ -15,7 +15,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-peering-manager";
   version = "0.3.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
index fce72ae26d74..195edcba560b 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -14,8 +14,6 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-plugin-prometheus-sd";
   version = "2.2.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
index 440502ad97d9..062a00fcf044 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
@@ -19,8 +19,6 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-qrcode";
   version = "1.0.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
index a295074a8c30..54e6376a5b48 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-reorder-rack";
   version = "1.1.5";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix
index cc6905fb7457..44d599243377 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-rir-manager";
   version = "0.4.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
index eff1373f69cb..f5e46c896847 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
@@ -8,8 +8,6 @@
   django-polymorphic,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-routing";
   version = "0.5.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
index afcc328a0efe..2be18dac2534 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
@@ -9,8 +9,6 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-secrets";
   version = "3.1.1";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index 5cf75f551d28..7a279513835a 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -7,8 +7,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-security";
   version = "1.6.8";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
index 983d7d126ba9..10fbb11e9586 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-sqids";
   version = "0.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
index e15f0e717493..225fa2530dfc 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
@@ -9,8 +9,6 @@
   python,
 }:
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "netbox-topology-views";
   version = "4.7.0";
   pyproject = true;
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
index 640e2672a5bb..b0d54aefff8b 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
@@ -10,7 +10,6 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-wdm";
   version = "0.2.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jsenecal";
