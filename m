From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/nordvpn: fix norduserd not starting in headless sessions
Date: Tue, 29 Sep 2026 14:42:23 +0000
Message-ID: <568291.patch.da1be2faac07@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/da1be2faac07083141d18eb4e370182fc637d26f
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Headless/non-graphical sessions were failing to get it started.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 nixos/modules/services/networking/nordvpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index ac97f65a0c9c..47c0b65cc8ab 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -163,7 +163,7 @@ in
         Restart = "on-failure";
         RestartSec = 5;
       };
-      wantedBy = [ "graphical-session.target" ];
+      wantedBy = [ "default.target" ];
       wants = [ "network-online.target" ];
     };
 
