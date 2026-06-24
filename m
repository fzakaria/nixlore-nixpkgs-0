From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Wed, 24 Jun 2026 17:12:49 +0000
Message-ID: <533376.c4791830100@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4791830100
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working, but as I feared, this heavily regresses CI performance.
| metric                                          |     mean_before |      mean_after |      mean_diff |   mean_pct_change |
|-------------------------------------------------|-----------------|-----------------|----------------|-------------------|
| time.cpu                             |         21.9585 |         26.5902 |         4.6317 |           21.0929 |
| time.gc                               |          0.7130 |          0.7270 |         0.0140 |            1.9635 |
| time.gcFraction               |          0.0325 |          0.0273 |        -0.0051 |          -15.7973 |
| gc.heapSize                       | 2315517952.0000 | 2483290112.0000 | 167772160.0000 |            7.2456 |
| gc.totalBytes                   | 3876721616.0000 | 4064645232.0000 | 187923616.0000 |            4.8475 |
| envs.bytes                         |  518874696.0000 |  520299576.0000 |   1424880.0000 |            0.2746 |
| list.bytes                         |   70970848.0000 |   71028248.0000 |     57400.0000 |            0.0809 |
| sets.bytes                         | 1766385560.0000 | 1951271904.0000 | 184886344.0000 |           10.4669 |
| symbols.bytes                   |    1749483.0000 |    1749703.0000 |       220.0000 |            0.0126 |
| values.bytes                     |  794884544.0000 |  796325552.0000 |   1441008.0000 |            0.1813 |
| envs.number                       |   23885504.0000 |   23971038.0000 |     85534.0000 |            0.3581 |
| nrAvoided                           |   34043234.0000 |   34114190.0000 |     70956.0000 |            0.2084 |
| nrExprs                               |    2151194.0000 |    2151376.0000 |       182.0000 |            0.0085 |
| nrFunctionCalls               |   21034057.0000 |   21112973.0000 |     78916.0000 |            0.3752 |
| nrLookups                           |   10435028.0000 |   10507675.0000 |     72647.0000 |            0.6962 |
| nrOpUpdateValuesCopied |   55417199.0000 |   62834017.0000 |   7416818.0000 |           13.3836 |
| nrOpUpdates                       |    4846420.0000 |    4862352.0000 |     15932.0000 |            0.3287 |
| nrPrimOpCalls                   |   12974468.0000 |   13013902.0000 |     39434.0000 |            0.3039 |
| nrThunks                             |   31255864.0000 |   31339890.0000 |     84026.0000 |            0.2688 |
| sets.number                       |    7554315.0000 |    7563218.0000 |      8903.0000 |            0.1179 |
| symbols.number                 |     126350.0000 |     126358.0000 |         8.0000 |            0.0063 |
| values.number                   |   49680284.0000 |   49770347.0000 |     90063.0000 |            0.1813 |
| envs.elements                   |   40973833.0000 |   41066409.0000 |     92576.0000 |            0.2259 |
| list.concats                     |    1761698.0000 |    1761705.0000 |         7.0000 |            0.0004 |
| list.elements                   |    8871356.0000 |    8878531.0000 |      7175.0000 |            0.0809 |
| sets.elements                   |   99067625.0000 |  110609667.0000 |  11542042.0000 |           11.6507 |

Feel free to reproduce. Tested by:
1. checking out `1fbad9f3afcd` (the commit this PR is based on)
2. running `nix-build ci -A eval.baseline --arg evalSystems '[ "x86_64-linux" ]' --arg quickTest true --out-link baseline`
3. Checking out the head commit of the PR
4. Applying this diff to add a broken package:
```patch
diff --git a/pkgs/applications/misc/cubocore-packages/coregarage/default.nix b/pkgs/applications/misc/cubocore-packages/coregarage/default.nix
index 74b5bbd5a7cf..7d7a3d94dc2a 100644
--- a/pkgs/applications/misc/cubocore-packages/coregarage/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coregarage/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Settings manager for the C Suite";
     mainProgram = "coregarage";
+    problems.removal.message = "some message";
     homepage = "https://gitlab.com/cubocore/coreapps/coregarage";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
```
5. Running `nix-build ci -A eval.full --arg evalSystems '[ "x86_64-linux" ]' --arg quickTest true --arg baseline ./baseline --out-link compare`
6. Reading `./compare/step-summary.md`

I'd like to try to lower this regression, as CI runs on every single PR.
