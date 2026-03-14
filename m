From: "benoitdr" <benoit.drooghaag@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spice-vdagentd: add systemd user service for Wayland support
Date: Sat, 14 Mar 2026 21:13:43 +0000
Message-ID: <499922.patch.706729fed65b@nixpkgs.nixlore.dev>
In-Reply-To: <499922@nixpkgs.nixlore.dev>
References: <499922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499922/commits/706729fed65b039280bbc43e522cb14cb741edec
X-GitHub-Login: benoitdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spice-vdagentd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
index e829f733c401..2ed794d72a14 100644
--- a/nixos/modules/services/misc/spice-vdagentd.nix
+++ b/nixos/modules/services/misc/spice-vdagentd.nix
@@ -29,5 +29,16 @@ in
         ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd";
       };
     };
+
+    systemd.user.services.spice-vdagent = {
+      description = "SPICE agent for graphical session";
+      partOf = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent -x -f xdg-desktop";
+        Restart = "on-failure";
+      };
+    };
   };
 }
