From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spice-vdagent: Fix desktop resize with user service
Date: Fri, 17 Jul 2026 14:19:46 +0000
Message-ID: <542968.patch.dce865327e58@nixpkgs.nixlore.dev>
In-Reply-To: <542968@nixpkgs.nixlore.dev>
References: <542968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542968/commits/dce865327e584956b365cb14da32c2d270e119a7
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service options are same as unit files provided by upstream project.
Fixes: https://github.com/NixOS/nixpkgs/issues/481078
---
 nixos/modules/services/misc/spice-vdagentd.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
index e829f733c401..e3aa10146aec 100644
--- a/nixos/modules/services/misc/spice-vdagentd.nix
+++ b/nixos/modules/services/misc/spice-vdagentd.nix
@@ -29,5 +29,18 @@ in
         ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd";
       };
     };
+
+    systemd.user.services.spice-vdagent = {
+      description = "Spice guest session agent";
+      documentation = [ "man:spice-vdagent(1)" ];
+      unitConfig.ConditionPathExists = "/run/spice-vdagentd/spice-vdagent-sock";
+      after = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent -x";
+        StandardError = "null";
+      };
+    };
   };
 }
