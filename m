From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] wip
Date: Fri, 05 Sep 2025 15:45:37 +0000
Message-ID: <440454.patch.eb5b0a392ce8@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/eb5b0a392ce8435fb2c5ffba92a95f525bbad2b6
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ax25/axports.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ax25/axports.nix b/nixos/modules/services/networking/ax25/axports.nix
index 5c6853b5e4eb..aaee77afcaef 100644
--- a/nixos/modules/services/networking/ax25/axports.nix
+++ b/nixos/modules/services/networking/ax25/axports.nix
@@ -144,10 +144,9 @@ in
           Type = "exec";
           ExecStart = "${portCfg.package}/bin/kissattach ${portCfg.tty} ${portName}";
           # kissattach has a race condition that can sometimes lead to dependent services
-          # being unable to start when the ax* device has not yet been created. ax* device
-          # numbering doesn't seem to be declarative so for now well sleep.
+          # being unable to start when the ax* device has not yet been created.
           ExecStartPost = pkgs.writeShellScript "wait-for-ax25-axports" ''
-            sleep 2
+            until ${pkgs.iproute2}/bin/ip --json link show | ${pkgs.jq}/bin/jq -re '.[] | select(.address == "${portCfg.callsign}") | .ifname'; do sleep 0.5; done
           '';
         };
         postStart = optionalString (portCfg.kissParams != null) ''
