From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meilisearch: allow access to proc for memory limit
Date: Sat, 13 Sep 2025 07:48:07 +0000
Message-ID: <442565.patch.5c43592f4f5f@nixpkgs.nixlore.dev>
In-Reply-To: <442565@nixpkgs.nixlore.dev>
References: <442565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442565/commits/5c43592f4f5f4c024d235563701a0fd12de40f4a
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meilisearch requires access to more infomration in /proc to caluclate it's memory limits

Resolves #441978
---
 nixos/modules/services/search/meilisearch.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index f8e7bb573ca9..8a32cf302fa1 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -256,7 +256,9 @@ in
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
 
-        ProcSubset = "pid";
+        # Meilisearch needs to determine cgroup memory limits to set its own memory limits.
+        # This means this can't be set to "pid"
+        ProcSubset = "all";
         ProtectProc = "invisible";
 
         NoNewPrivileges = true;
