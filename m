From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freeradius: decrease RestartSec to 1s
Date: Sun, 09 Aug 2026 11:15:33 +0000
Message-ID: <550744.patch.ad5c5f617f5d@nixpkgs.nixlore.dev>
In-Reply-To: <550744@nixpkgs.nixlore.dev>
References: <550744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550744/commits/ad5c5f617f5d2134ed799a3a5df9faa25afb7970
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2s we have exactly 5 attempts in a window of 10s which means that
systemd will never ratelimit this service's start requests on e.g. a
broken configuration.

That means that the service will indefinitely try to restart itself
without reasonable monitoring coverage or `systemctl --failed` noticing.

Decreasing to 1s still seems fine and works around that problem.
---
 nixos/modules/services/networking/freeradius.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
index cd766f919579..081085d884bd 100644
--- a/nixos/modules/services/networking/freeradius.nix
+++ b/nixos/modules/services/networking/freeradius.nix
@@ -28,7 +28,7 @@ let
       ProtectSystem = "full";
       ProtectHome = "on";
       Restart = "on-failure";
-      RestartSec = 2;
+      RestartSec = 1;
       LogsDirectory = "radius";
     };
   };
