From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: load tcp_diag kernel module if tcpstat node collector is enabled
Date: Thu, 25 Jun 2026 20:20:36 +0000
Message-ID: <535387.patch.d7c43c564385@nixpkgs.nixlore.dev>
In-Reply-To: <535387@nixpkgs.nixlore.dev>
References: <535387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535387/commits/d7c43c564385e79b9c2c679b461412f41993239e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tcpstat depends on tcp_diag kernel module.
If security.lockKernelModules is enabled, this module can't be loaded at runtime despite being required.
Fix: load the kernel module if tcpstat is enabled.
---
 .../services/monitoring/prometheus/exporters.nix     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..0860e615ac90 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -577,6 +577,18 @@ in
         hardware.rtl-sdr.enable = mkDefault true;
       })
     ]
+    ++ [
+      (mkIf config.services.prometheus.exporters.node.enable {
+        # tcpstat depends on tcp_diag kernel module.
+        # If security.lockKernelModules is enabled, this module can't be loaded at runtime despite being required.
+        # Fix: load the kernel module if tcpstat is enabled.
+        boot.kernelModules =
+          lib.optionals (lib.elem "tcpstat" config.services.prometheus.exporters.node.enabledCollectors)
+            [
+              "tcp_diag"
+            ];
+      })
+    ]
     ++ [
       (mkIf config.services.postfix.enable {
         services.prometheus.exporters.postfix.group = mkDefault config.services.postfix.setgidGroup;
