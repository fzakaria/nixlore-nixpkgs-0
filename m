From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-qrcode: configure nix-update-script to ignore broken release .0.0.14
Date: Wed, 20 May 2026 14:40:12 +0000
Message-ID: <522256.patch.cdbaba823ac4@nixpkgs.nixlore.dev>
In-Reply-To: <522256@nixpkgs.nixlore.dev>
References: <522256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522256/commits/cdbaba823ac46c5035c95ed4852cc439b69bca92
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-qrcode/package.nix      | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
index 24932bcc2a64..7266fd42f2e1 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
@@ -15,6 +15,8 @@
   django,
   netaddr,
   netbox,
+
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -49,6 +51,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_qrcode" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   meta = {
     description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
     homepage = "https://github.com/netbox-community/netbox-qrcode";
