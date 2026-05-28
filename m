From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos/immich: fix matplotlib warning in machine-learning"
Date: Thu, 28 May 2026 20:32:07 +0000
Message-ID: <525339.patch.87f07986f1d3@nixpkgs.nixlore.dev>
In-Reply-To: <525339@nixpkgs.nixlore.dev>
References: <525339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525339/commits/87f07986f1d3f175be1d1792519043cdb3c4b9dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cb2ed10279429d9d216f0e4c9ce29c032ad10b20 because
immich-machine-learning no longer transitively depends on matplotlib.
---
 nixos/modules/services/web-apps/immich.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index eaa0e3b0b403..a45a4d5492cc 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -380,8 +380,6 @@ in
       MACHINE_LEARNING_WORKERS = "1";
       MACHINE_LEARNING_WORKER_TIMEOUT = "120";
       MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
-      # TODO: drop when insightface no longer unconditionally imports matplotlib
-      MPLCONFIGDIR = "/var/cache/immich";
       XDG_CACHE_HOME = "/var/cache/immich";
       IMMICH_HOST = "localhost";
       IMMICH_PORT = "3003";
