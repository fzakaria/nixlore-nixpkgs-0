From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] fixup! nixos/karrot: init module and test
Date: Fri, 06 Nov 2026 12:36:09 +0000
Message-ID: <583995.patch.c50864461621@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/c508644616211dbf72f76fff19c5d6340675625d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/karrot.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/nixos/tests/web-apps/karrot.nix b/nixos/tests/web-apps/karrot.nix
index 2c0c3ad170d3..eb43b2695583 100644
--- a/nixos/tests/web-apps/karrot.nix
+++ b/nixos/tests/web-apps/karrot.nix
@@ -51,5 +51,45 @@
         machine.succeed("karrot-manage check")
   '';
 
+  # Debug interactively with:
+  # - nix run .#nixosTests.karrot.driverInteractive -L
+  # - start_all() / run_tests()
+  interactive.sshBackdoor.enable = true;
+  interactive.nodes.machine =
+    { config, ... }:
+    let
+      inherit (config.services.karrot.settings.listen) port;
+    in
+    {
+      # not needed, only for manual interactive debugging
+      virtualisation.memorySize = 4096;
+      environment.systemPackages = with pkgs; [
+        htop
+      ];
+
+      virtualisation.forwardPorts =
+        map
+          (p: {
+            from = "host";
+            host.port = p;
+            guest.port = p;
+          })
+          [
+            port
+          ]
+        ++ lib.optionals config.services.karrot.nginx.enable [
+          {
+            from = "host";
+            host.port = 8080;
+            guest.port = 80;
+          }
+        ];
+
+      # forwarded ports need to be accessible
+      networking.firewall.allowedTCPPorts = [
+        port
+      ] ++ lib.optional config.services.karrot.nginx.enable 80;
+    };
+
   meta.teams = with lib.teams; [ ngi ];
 }
