From: "Julien Moutinho" <julm+ngipkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tor: do not bind storeDir when systemd-confinement is enabled
Date: Tue, 20 Jan 2026 16:47:21 +0000
Message-ID: <482005.patch.d5d3834b9da4@nixpkgs.nixlore.dev>
In-Reply-To: <482005@nixpkgs.nixlore.dev>
References: <482005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482005/commits/d5d3834b9da4da874242c6ce09c2cf2766d69eb3
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it undermines systemd-confinement
whose job is to filter what gets bind mounted from the storeDir.
---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 0c86f9572e09..53a79984a38d 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1441,9 +1441,9 @@ in
         #InaccessiblePaths = [ "-+${runDir}/root" ];
         UMask = "0066";
         BindReadOnlyPaths = [
-          builtins.storeDir
           "/etc"
         ]
+        ++ lib.optional (!config.systemd.services.tor.confinement.enable) builtins.storeDir
         ++ lib.optionals config.services.resolved.enable [
           "/run/systemd/resolve/stub-resolv.conf"
           "/run/systemd/resolve/resolv.conf"
