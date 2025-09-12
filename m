From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] pkgs/top-level/metrics.nix: save the raw files, compressing the output
Date: Fri, 12 Sep 2025 21:11:07 +0000
Message-ID: <442477.patch.251dff3a3e2a@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/251dff3a3e2a057cb7c3f8e46e15e1d95211c012
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index fe1ddb0304cb..e8ace0e84806 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -12,6 +12,11 @@ stdenvNoCC.mkDerivation {
   __structuredAttrs = true;
   inherit evalSystem nixpkgs;
 
+  outputs = [
+    "out"
+    "raw"
+  ];
+
   nativeBuildInputs = map lib.getBin [
     pkgs.nix
     pkgs.time
@@ -45,11 +50,13 @@ stdenvNoCC.mkDerivation {
       shift
 
       echo "running $@"
-      local output="$name.out"
-      local nix_stats="$name-nix-stats.json"
-      local time_stats="$name-time-stats.json"
 
-      NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" time -o "$time_stats" "$@" > "$output"
+      mkdir -p "$raw/$name"
+      local output="$raw/$name/output"
+      local nix_stats="$raw/$name/nix-stats.json"
+      local time_stats="$raw/$name/time-stats.json"
+
+      NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH="$nix_stats" command time -o "$time_stats" -- "$@" > "$output"
 
       # Show the Nix statistics and the `time` statistics.
       echo "Nix statistics for $@"
@@ -84,15 +91,18 @@ stdenvNoCC.mkDerivation {
     run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --json
 
     # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
-    num="$(wc -l < nix-env.qa.out)"
+    num="$(wc -l < $raw/nix-env.qa/output)"
     echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
-    qaCountDrv="$(jq -r 'reduce .[].drvPath as $d (0; .+1)' < nix-env.qaDrv.out)"
+    qaCountDrv="$(jq -r 'reduce .[].drvPath as $d (0; .+1)' $raw/nix-env.qaDrv/output)"
     numBroken="$((num - $qaCountDrv))"
     echo "nix-env.qaCountBroken $numBroken" >> $out/nix-support/hydra-metrics
 
     lines="$(find "$nixpkgs" -name "*.nix" -type f | xargs cat | wc -l)"
     echo "loc $lines" >> $out/nix-support/hydra-metrics
 
+    # Compress the raw output
+    xz -v $raw/*/output
+
     runHook postInstall
   '';
 
