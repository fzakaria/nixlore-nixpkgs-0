From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lauti: fix type on services.lauti.secrets
Date: Wed, 10 Jun 2026 09:09:29 +0000
Message-ID: <530274.patch.78ccf946ce37@nixpkgs.nixlore.dev>
In-Reply-To: <530274@nixpkgs.nixlore.dev>
References: <530274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530274/commits/78ccf946ce375cbc87f262d049c29a16efee148b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This made it impossible to set multiple secret files

(cherry picked from commit 1daadb6e879d916a201df2b62e4a97149b4ab25e)
---
 nixos/modules/services/web-apps/lauti.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lauti.nix b/nixos/modules/services/web-apps/lauti.nix
index a804e1943743..8b995b527174 100644
--- a/nixos/modules/services/web-apps/lauti.nix
+++ b/nixos/modules/services/web-apps/lauti.nix
@@ -74,7 +74,7 @@ in
         ExecStart = lib.getExe pkgs.lauti;
         WorkingDirectory = cfg.dataDir;
         StateDirectory = default;
-        EnvironmentFile = [ cfg.secrets ];
+        EnvironmentFile = cfg.secrets;
 
         # hardening
         AmbientCapabilities = "";
