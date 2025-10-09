From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/spice-vdagentd: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:48 +0000
Message-ID: <450232.patch.3da685ba5199@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/3da685ba519961c75cbecdf4a045add490c1a1a5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spice-vdagentd.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
index e829f733c401..6a2d35f558c7 100644
--- a/nixos/modules/services/misc/spice-vdagentd.nix
+++ b/nixos/modules/services/misc/spice-vdagentd.nix
@@ -21,12 +21,10 @@ in
     systemd.services.spice-vdagentd = {
       description = "spice-vdagent daemon";
       wantedBy = [ "graphical.target" ];
-      preStart = ''
-        mkdir -p "/run/spice-vdagentd/"
-      '';
       serviceConfig = {
         Type = "forking";
         ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd";
+        RuntimeDirectory = "spice-vdagentd";
       };
     };
   };
