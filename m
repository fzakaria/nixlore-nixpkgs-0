From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ci/eval: fix min-free-swap report
Date: Sat, 09 Aug 2025 10:01:53 +0000
Message-ID: <432225.patch.037db9a08a03@nixpkgs.nixlore.dev>
In-Reply-To: <432225@nixpkgs.nixlore.dev>
References: <432225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432225/commits/037db9a08a032a1a63198278d4f7281fb2618abd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was checking the wrong condition, likely from a copy&pasto.

(cherry picked from commit 0a5944572275dd042453303c964130e9e6aaa0a3)
---
 ci/eval/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 21285757a277..9de67643e709 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -167,7 +167,7 @@ let
             if [[ ! -f "$out/${evalSystem}/min-avail-memory" ]] || (( availMemory < $(<$out/${evalSystem}/min-avail-memory) )); then
               echo "$availMemory" > $out/${evalSystem}/min-avail-memory
             fi
-            if [[ ! -f $out/${evalSystem}/min-free-swap ]] || (( availMemory < $(<$out/${evalSystem}/min-free-swap) )); then
+            if [[ ! -f $out/${evalSystem}/min-free-swap ]] || (( freeSwap < $(<$out/${evalSystem}/min-free-swap) )); then
               echo "$freeSwap" > $out/${evalSystem}/min-free-swap
             fi
             sleep 4
