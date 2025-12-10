From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meilisearch: enable experimental dumpless upgrade by default
Date: Wed, 10 Dec 2025 15:27:04 +0000
Message-ID: <469620.patch.e8d7ea8b88cb@nixpkgs.nixlore.dev>
In-Reply-To: <469620@nixpkgs.nixlore.dev>
References: <469620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469620/commits/e8d7ea8b88cb2c58ee320e66f70a3e76eb79f072
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #327978
---
 nixos/modules/services/search/meilisearch.md  | 2 ++
 nixos/modules/services/search/meilisearch.nix | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/modules/services/search/meilisearch.md b/nixos/modules/services/search/meilisearch.md
index 5f906ae9ed96..4db76aae4d70 100644
--- a/nixos/modules/services/search/meilisearch.md
+++ b/nixos/modules/services/search/meilisearch.md
@@ -38,4 +38,6 @@ you first need to add documents to an index before you can search for documents.
 
 - `dump_dir` and `snapshot_dir` are set to `/var/lib/meilisearch/dumps` and `/var/lib/meilisearch/snapshots`, respectively. This is equivalent to the upstream defaults.
 
+- `experimental_dumpless_upgrade` is set to true by default in order to allow unattended upgrades.
+
 - All other options inherit their upstream defaults. In particular, the default configuration uses `env = "development"`, which doesn't require a master key, in which case all routes are unprotected.
diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index fd0dccbb306f..326e89e62fc1 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -179,6 +179,9 @@ in
 
       # this is intentionally different from upstream's default.
       no_analytics = lib.mkDefault true;
+
+      # allow updating without manual intervention
+      experimental_dumpless_upgrade = lib.mkDefault true;
     };
 
     # used to restore dumps
