From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tzupdate: restart on failure and with delay
Date: Tue, 19 Aug 2025 20:15:49 +0000
Message-ID: <435089.patch.a56be322f45c@nixpkgs.nixlore.dev>
In-Reply-To: <435089@nixpkgs.nixlore.dev>
References: <435089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435089/commits/a56be322f45c9ecdd3f033a76f36bb438793aa02
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tzupdate.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
index 2ef79bdbfabc..5d5ad237ad06 100644
--- a/nixos/modules/services/misc/tzupdate.nix
+++ b/nixos/modules/services/misc/tzupdate.nix
@@ -60,9 +60,16 @@ in
           timedatectl set-timezone "$timezone"
         fi
       '';
-
       serviceConfig = {
         Type = "oneshot";
+
+        # Wait for the network to become reachable by restarting it directly on
+        # failure and increasing the restart delay successively.
+        Restart = "on-failure";
+        RestartMode = "direct";
+        RestartSec = "1 second";
+        RestartMaxDelaySec = "1 minute";
+        RestartSteps = 10;
       };
     };
 
