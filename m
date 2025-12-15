From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/woodpecker: use lib.getExe for server service
Date: Mon, 15 Dec 2025 15:07:32 +0000
Message-ID: <471052.patch.410799870669@nixpkgs.nixlore.dev>
In-Reply-To: <471052@nixpkgs.nixlore.dev>
References: <471052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471052/commits/41079987066951f7e7bfc497bf90e0ae5608069d
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/woodpecker/server.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
index 5825868e9fe1..3ab4d9070585 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/server.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/server.nix
@@ -61,7 +61,7 @@ in
           UMask = "0007";
           ConfigurationDirectory = "woodpecker-server";
           EnvironmentFile = cfg.environmentFile;
-          ExecStart = "${cfg.package}/bin/woodpecker-server";
+          ExecStart = lib.getExe cfg.package;
           Restart = "on-failure";
           RestartSec = 15;
           CapabilityBoundingSet = "";
