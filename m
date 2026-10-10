From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 10 Oct 2026 21:32:28 +0000
Message-ID: <572608.patch.4b0bd5e2bd8b@nixpkgs.nixlore.dev>
In-Reply-To: <572608@nixpkgs.nixlore.dev>
References: <572608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572608/commits/4b0bd5e2bd8bf21c21ffe7ea2eca29022c851ce6
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now necessary because we removed a patch from systemd where we
made it search in its own outPath.
---
 nixos/modules/system/boot/networkd.nix | 35 ++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 8168f0bf7762..afdf18438ec8 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4207,7 +4207,7 @@ let
   stage2Config =
     let
       cfg = config.systemd.network;
-      unitFiles = mkUnitFiles "" cfg;
+      unitFiles = (mkUpstreamUnitFiles "" config.systemd.package) // (mkUnitFiles "" cfg);
     in
     mkMerge [
       (commonConfig config)
@@ -4289,7 +4289,8 @@ let
 
       {
         systemd.network.enable = mkDefault config.boot.initrd.network.enable;
-        systemd.contents = mkUnitFiles "/etc/" cfg;
+        systemd.contents =
+          (mkUpstreamUnitFiles "/etc/" config.boot.initrd.systemd.package) // (mkUnitFiles "/etc/" cfg);
 
         # Networkd link files are used early by udev to set up interfaces early.
         # This must be done in stage 1 to avoid race conditions between udev and
@@ -4345,6 +4346,36 @@ let
       })
     ];
 
+  upstreamUnits = [
+    "80-6rd-tunnel.link"
+    "80-6rd-tunnel.network"
+    "80-container-host0-tun.network"
+    "80-container-host0.network"
+    "80-container-vb.link"
+    "80-container-vb.network"
+    "80-container-ve.link"
+    "80-container-ve.network"
+    "80-container-vz.link"
+    "80-container-vz.network"
+    "80-namespace-ns-tun.link"
+    "80-namespace-ns-tun.network"
+    "80-namespace-ns.link"
+    "80-namespace-ns.network"
+    "80-vm-vt.link"
+    "80-vm-vt.network"
+    "80-wifi-adhoc.network"
+    "99-default.link"
+  ];
+
+  mkUpstreamUnitFiles =
+    prefix: systemd:
+    listToAttrs (
+      map (name: {
+        name = "${prefix}systemd/network/${name}";
+        value.source = "${systemd}/lib/systemd/network/${name}";
+      }) upstreamUnits
+    );
+
 in
 
 {
