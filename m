From: "Cody Allen" <cody@crumpy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meilisearch: fix dumpless upgrade config field name
Date: Sat, 01 Aug 2026 19:18:54 +0000
Message-ID: <548169.patch.20eb3b9da753@nixpkgs.nixlore.dev>
In-Reply-To: <548169@nixpkgs.nixlore.dev>
References: <548169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548169/commits/20eb3b9da7536ee5bd9d5f07492d14baec7dc2ad
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #547346, the meilisearch nixos module was failing to start because
of a breaking change to a meilisearch configuration field name.

[meilisearch 1.51.0](https://github.com/meilisearch/meilisearch/releases/tag/v1.51.0) release notes include the following:

> The flag `—-experimental-dumpless-upgrade` is renamed `—-upgrade-db`, keeping the exact same behavior.

This makes the necessary change to the yaml config file (which uses snake_case unlike the CLI flag).
---
 nixos/modules/services/search/meilisearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 80aca66daf17..e8c8044ec988 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -184,7 +184,7 @@ in
       no_analytics = lib.mkDefault true;
 
       # allow updating without manual intervention
-      experimental_dumpless_upgrade = lib.mkDefault true;
+      upgrade_db = lib.mkDefault true;
     };
 
     # used to restore dumps
