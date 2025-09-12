From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] pkgs/top-level/metrics.nix: convince the time command to output JSON
Date: Fri, 12 Sep 2025 21:11:02 +0000
Message-ID: <442477.patch.94f1da567e47@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/94f1da567e4717c81fc28195a6eb301e720303b6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, name the JSON files with the .json extension and the name of the run being produced.
---
 pkgs/top-level/metrics.nix | 43 +++++++++++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 702dcea29d27..ba5de46f40ad 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -44,35 +44,37 @@ stdenvNoCC.mkDerivation {
       shift
 
       echo "running $@"
+      local nix_stats="$name-nix-stats.json"
+      local time_stats="$name-time-stats.json"
 
       case "$name" in
         # Redirect stdout to /dev/null to avoid hitting "Output Limit Exceeded" on Hydra.
         nix-env.qaDrv)
-          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats-nix time -o stats-time "$@" >/dev/null ;;
+          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" >/dev/null ;;
         *)
-          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats-nix time -o stats-time "$@" ;;
+          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" ;;
       esac
 
       # Show the Nix statistics and the `time` statistics.
-      cat stats-nix
+      cat "$nix_stats"
       echo
-      cat stats-time
+      cat "$time_stats"
       echo
 
-      cpuTime="$(jq '.cpuTime' < stats-nix)"
+      cpuTime="$(jq '.cpuTime' < "$nix_stats")"
       [[ -n $cpuTime ]] || exit 1
       echo "$name.time $cpuTime s" >> $out/nix-support/hydra-metrics
 
-      maxresident="$(sed -e 's/.* \([0-9]\+\)maxresident.*/\1/ ; t ; d' < stats-time)"
+      maxresident="$(jq '.max_resident_set_kb' < "$time_stats")"
       [[ -n $maxresident ]] || exit 1
       echo "$name.maxresident $maxresident KiB" >> $out/nix-support/hydra-metrics
 
       # Nix also outputs `.symbols.bytes` but since that wasn't summed originally, we don't count it here.
-      allocations="$(jq '[.envs,.list,.values,.sets] | map(.bytes) | add' < stats-nix)"
+      allocations="$(jq '[.envs,.list,.values,.sets] | map(.bytes) | add' < "$nix_stats")"
       [[ -n $allocations ]] || exit 1
       echo "$name.allocations $allocations B" >> $out/nix-support/hydra-metrics
 
-      values="$(jq '.values.number' < stats-nix)"
+      values="$(jq '.values.number' < "$nix_stats")"
       [[ -n $values ]] || exit 1
       echo "$name.values $values" >> $out/nix-support/hydra-metrics
     }
@@ -166,4 +168,29 @@ stdenvNoCC.mkDerivation {
       - [nixos.smallContainer.values](https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nixos.smallContainer.values)
     '';
   };
+
+  # Convince `time` to output in JSON
+  env.TIME = builtins.toJSON {
+    real_time = "%e";
+    user_time = "%U";
+    sys_time = "%S";
+    cpu_percent = "%P";
+    max_resident_set_kb = "%M";
+    avg_resident_set_kb = "%t";
+    avg_total_mem_kb = "%K";
+    avg_data_kb = "%D";
+    avg_stack_kb = "%p";
+    avg_unshared_data_kb = "%X";
+    avg_shared_text_kb = "%Z";
+    page_faults_major = "%F";
+    page_faults_minor = "%R";
+    swaps = "%W";
+    context_switches_voluntary = "%c";
+    context_switches_involuntary = "%w";
+    io_reads = "%I";
+    io_writes = "%O";
+    signals_received = "%k";
+    exit_status = "%x";
+    command = "%C";
+  };
 }
