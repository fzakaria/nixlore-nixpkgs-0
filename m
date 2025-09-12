From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] pkgs/top-level/metrics.nix: just run nix-env -qa once
Date: Fri, 12 Sep 2025 21:11:06 +0000
Message-ID: <442477.patch.dfd90bf4c07b@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/dfd90bf4c07b6eb3d101190c2ad2369c92ea52d5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we save the output, we can use it later with a little `jq`.
---
 pkgs/top-level/metrics.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 14ed1092e9ee..fe1ddb0304cb 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -45,16 +45,11 @@ stdenvNoCC.mkDerivation {
       shift
 
       echo "running $@"
+      local output="$name.out"
       local nix_stats="$name-nix-stats.json"
       local time_stats="$name-time-stats.json"
 
-      case "$name" in
-        # Redirect stdout to /dev/null to avoid hitting "Output Limit Exceeded" on Hydra.
-        nix-env.qaDrv)
-          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" >/dev/null ;;
-        *)
-          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" ;;
-      esac
+      NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" > "$output"
 
       # Show the Nix statistics and the `time` statistics.
       echo "Nix statistics for $@"
@@ -89,11 +84,11 @@ stdenvNoCC.mkDerivation {
     run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --json
 
     # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
-    num="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa | wc -l)"
+    num="$(wc -l < nix-env.qa.out)"
     echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
-    qaCountDrv="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path | wc -l)"
-    num="$((num - $qaCountDrv))"
-    echo "nix-env.qaCountBroken $num" >> $out/nix-support/hydra-metrics
+    qaCountDrv="$(jq -r 'reduce .[].drvPath as $d (0; .+1)' < nix-env.qaDrv.out)"
+    numBroken="$((num - $qaCountDrv))"
+    echo "nix-env.qaCountBroken $numBroken" >> $out/nix-support/hydra-metrics
 
     lines="$(find "$nixpkgs" -name "*.nix" -type f | xargs cat | wc -l)"
     echo "loc $lines" >> $out/nix-support/hydra-metrics
