From: "Ross Brunton" <bruntonross@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-appservice-discord: Don't set WorkingDirectory
Date: Fri, 05 Jun 2026 17:11:48 +0000
Message-ID: <528500.patch.11b0ae2302bc@nixpkgs.nixlore.dev>
In-Reply-To: <528500@nixpkgs.nixlore.dev>
References: <528500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528500/commits/11b0ae2302bc7de865bc10fe1af3954f22c3edec
X-GitHub-Login: RossBrunton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not required, and removing it fixes #527654 since the package
no longer has a `passthru`.
---
 nixos/modules/services/matrix/appservice-discord.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
index cf3c8ea20eae..4284766cd023 100644
--- a/nixos/modules/services/matrix/appservice-discord.nix
+++ b/nixos/modules/services/matrix/appservice-discord.nix
@@ -144,7 +144,6 @@ in
 
         DynamicUser = true;
         PrivateTmp = true;
-        WorkingDirectory = "${cfg.package}/${cfg.package.passthru.nodeAppDir}";
         StateDirectory = baseNameOf dataDir;
         UMask = "0027";
         EnvironmentFile = cfg.environmentFile;
