From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 11:11:47 +0000
Message-ID: <483216.rc2749403783@nixpkgs.nixlore.dev>
In-Reply-To: <483216.rc2748638804@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev> <483216.rc2748638804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#discussion_r2749403783
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
> @@ -0,0 +1,3 @@
> +{ lib, fetchFromGitea }:
> +# fetchFromGitea, but domain is set to 'codeberg.org'.
> +lib.makeOverridable ({ ... }@args: fetchFromGitea ({ domain = "codeberg.org"; } // args))

I checked the eval performance, here are some crude benchmarks:

Measuring the CPU time before and after these changes, calculating this ratio and getting their average, results in no significant changes:
```zsh
for i in $(seq 25); do
  git co 3562403503f705f700bcbd9b1c1bae1c6641f519~4
  NIX_SHOW_STATS=1 nix eval -f . arcan.src 2>before
  git co 3562403503f705f700bcbd9b1c1bae1c6641f519
  NIX_SHOW_STATS=1 nix eval -f . arcan.src 2>after
  echo $(( $(jq '.cpuTime' after) / $(jq '.cpuTime' before) )) >> ratios
done &>/dev/null
head -n5 ratios
echo average: $(awk '{sum += $1} END {print sum/NR}' ratios)
```
```console
1.0783441882822107
1.0946710952490855
0.97449146919973673
1.0730668769874763
0.98223330762226069
average: 1.00058
```

Diffing the stats before and after this change results in higher numbers (e.g. +58 thunks), I think it's fine:
```zsh
nixpkgs ❯ git co 3562403503f705f700bcbd9b1c1bae1c6641f519~4; NIX_SHOW_STATS=1 nix eval -f . arcan.src 2>before; g co 3562403503f705f700bcbd9b1c1bae1c6641f519; NIX_SHOW_STATS=1 nix eval -f . arcan.src 2>after; delta before after --keep-plus-minus-markers
```
```diff
before ⟶   after
─────────────────────────────────────────────────────────

1:
─────────────────────────────────────────────────────────
 {
-  "cpuTime": 0.20791099965572357,
+  "cpuTime": 0.20422999560832977,
   "envs": {
-    "bytes": 3359784,
-    "elements": 233728,
-    "number": 186245
+    "bytes": 3360456,
+    "elements": 233779,
+    "number": 186278
   },
   "gc": {
     "heapSize": 402915328,
-    "totalBytes": 56335904
+    "totalBytes": 56339168
   },
   "list": {
-    "bytes": 488664,
+    "bytes": 488680,
     "concats": 2731,
-    "elements": 61083
+    "elements": 61085
   },
-  "nrAvoided": 207009,
-  "nrFunctionCalls": 174303,
-  "nrLookups": 98278,
-  "nrOpUpdateValuesCopied": 1962231,
-  "nrOpUpdates": 7723,
-  "nrPrimOpCalls": 86099,
-  "nrThunks": 200648,
+  "nrAvoided": 207041,
+  "nrFunctionCalls": 174329,
+  "nrLookups": 98281,
+  "nrOpUpdateValuesCopied": 1962414,
+  "nrOpUpdates": 7727,
+  "nrPrimOpCalls": 86112,
+  "nrThunks": 200706,
   "sets": {
-    "bytes": 37933352,
-    "elements": 2357989,
-    "number": 25691
+    "bytes": 37936928,
+    "elements": 2358207,
+    "number": 25702
   },
   "sizes": {
     "Attr": 16,

33:
─────────────────────────────────────────────────────────
     "Value": 8
   },
   "symbols": {
-    "bytes": 381602,
-    "number": 40604
+    "bytes": 381635,
+    "number": 40606
   },
   "values": {
     "bytes": 0,
```
