From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless: enforce data directory presence
Date: Tue, 17 Mar 2026 20:40:59 +0000
Message-ID: <500824.patch.7979ef9c824d@nixpkgs.nixlore.dev>
In-Reply-To: <500824@nixpkgs.nixlore.dev>
References: <500824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500824/commits/7979ef9c824d37a861de45ed69f39d1d0d9b8fde
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of mounted directories, systemd needs to know that this
unit depends on this path to add the adequate dependency.

(Technically: these units, but adding one dependency is sufficient).
---
 nixos/modules/services/misc/paperless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 38a77f7aaace..9df4e99ff9a5 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -485,6 +485,7 @@ in
             PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
           };
           environment = env;
+          unitConfig.RequiresMountsFor = defaultServiceConfig.ReadWritePaths;
 
           preStart = ''
               # remove old papaerless-manage symlink
