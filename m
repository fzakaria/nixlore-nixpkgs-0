From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: disable GC warning
Date: Sat, 18 Oct 2025 17:45:25 +0000
Message-ID: <453280.patch.6a36bd31e827@nixpkgs.nixlore.dev>
In-Reply-To: <453280@nixpkgs.nixlore.dev>
References: <453280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453280/commits/6a36bd31e827ed55a47a935cc0157996d384942c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up more often recently, and breaks Eval because it prints on
stderr.

(cherry picked from commit 2b7ea9379ae3a1a97b25a79fc3017045ed77bc26)
---
 ci/eval/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index c7310a5052d0..9cc5ad6857b7 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -95,6 +95,10 @@ let
         system=$3
         outputDir=$4
 
+        # Default is 5, higher values effectively disable the warning.
+        # This randomly breaks Eval.
+        export GC_LARGE_ALLOC_WARN_INTERVAL=1000
+
         export NIX_SHOW_STATS=1
         export NIX_SHOW_STATS_PATH="$outputDir/stats/$myChunk"
         echo "Chunk $myChunk on $system start"
