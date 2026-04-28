From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Tue, 28 Apr 2026 08:21:23 +0000
Message-ID: <513844.c4333516829@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#issuecomment-4333516829
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have to look at the exact diff, to make sure the change itself is sound and safe for us.

For pure impact analysis i rebased the branch against current master. (hence the new commit `66a7c202f423` )

nix-instantiate stats: `master` vs `66a7c202f423d9013cb027e836ba4fc19e4d550e`

- **Base**: `master` (41359d74f ocamlPackages.earlybird: 1.3.5 -> 1.3.6 (#514311))
- **Rev**:  `66a7c202f423d9013cb027e836ba4fc19e4d550e` (66a7c202f lib/systems: store version of elaborated system without functions)

## hello.drvPath
```
NIX_SHOW_STATS=1 \
  NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate \
  --eval \
  -E \
  '(import ./. {}).hello.drvPath'
```
### Changed (17)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |      3,279,752 |      2,892,536 |   -11.8% |
| envs.elements                            |        241,508 |        217,307 |   -10.0% |
| envs.number                              |        168,461 |        144,260 |   -14.4% |
| gc.totalBytes                            |     49,090,656 |     47,621,776 |    -3.0% |
| list.bytes                               |        679,392 |        479,472 |   -29.4% |
| list.elements                            |         84,924 |         59,934 |   -29.4% |
| nrAvoided                                |        210,203 |        209,613 |    -0.3% |
| nrExprs                                  |        111,050 |        111,038 |    -0.0% |
| nrFunctionCalls                          |        148,533 |        124,333 |   -16.3% |
| nrLookups                                |        134,603 |         86,801 |   -35.5% |
| nrPrimOpCalls                            |        109,228 |         84,630 |   -22.5% |
| nrThunks                                 |        265,009 |        240,408 |    -9.3% |
| sets.bytes                               |     27,094,256 |     26,709,360 |    -1.4% |
| sets.elements                            |      1,615,187 |      1,591,428 |    -1.5% |
| sets.number                              |         52,136 |         51,938 |    -0.4% |
| values.bytes                             |     11,520,272 |     11,126,656 |    -3.4% |
| values.number                            |        720,017 |        695,416 |    -3.4% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          0.176 |          0.173 |    -1.5% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          0.176 |          0.173 |    -1.5% |
| time.gc                                  |          0.003 |          0.002 |   -33.3% |
| time.gcFraction                          |          0.017 |          0.012 |   -32.3% |

Unchanged (9)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.concats                             |          3,363 |          3,364 |    +0.0% |
| nrOpUpdateValuesCopied                   |      1,122,823 |      1,122,823 |    +0.0% |
| nrOpUpdates                              |         30,849 |         30,849 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |        394,833 |        394,860 |    +0.0% |
| symbols.number                           |         41,913 |         41,915 |    +0.0% |

## NixOS toplevel
```
NIX_SHOW_STATS=1 \
  NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate \
  --eval \
  --strict \
  -E \
  '(import ./nixos { configuration = { boot.loader.grub.device = "/dev/sda"; fileSystems."/".device = "/dev/sda1"; fileSystems."/".fsType = "ext4"; }; }).config.system.build.toplevel.name'
```
### Changed (17)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |     56,533,768 |     55,252,120 |    -2.3% |
| envs.elements                            |      4,176,251 |      4,096,148 |    -1.9% |
| envs.number                              |      2,890,470 |      2,810,367 |    -2.8% |
| gc.totalBytes                            |    364,188,944 |    359,334,400 |    -1.3% |
| list.bytes                               |      7,192,120 |      6,530,200 |    -9.2% |
| list.elements                            |        899,015 |        816,275 |    -9.2% |
| nrAvoided                                |      3,017,087 |      3,015,111 |    -0.1% |
| nrExprs                                  |      1,470,112 |      1,470,100 |    -0.0% |
| nrFunctionCalls                          |      2,500,717 |      2,420,615 |    -3.2% |
| nrLookups                                |      1,678,361 |      1,520,141 |    -9.4% |
| nrPrimOpCalls                            |      1,269,297 |      1,187,873 |    -6.4% |
| nrThunks                                 |      3,782,885 |      3,701,463 |    -2.2% |
| sets.bytes                               |    162,078,592 |    160,795,872 |    -0.8% |
| sets.elements                            |      8,883,436 |      8,804,253 |    -0.9% |
| sets.number                              |        830,984 |        830,326 |    -0.1% |
| values.bytes                             |     98,304,864 |     97,002,176 |    -1.3% |
| values.number                            |      6,144,054 |      6,062,636 |    -1.3% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          1.586 |          1.717 |    +8.2% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          1.586 |          1.717 |    +8.2% |
| time.gc                                  |          0.036 |          0.023 |   -36.1% |
| time.gcFraction                          |          0.023 |          0.013 |   -41.0% |

Unchanged (9)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.concats                             |        101,140 |        101,141 |    +0.0% |
| nrOpUpdateValuesCopied                   |      5,051,274 |      5,051,283 |    +0.0% |
| nrOpUpdates                              |        357,574 |        357,574 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |      1,109,061 |      1,109,088 |    +0.0% |
| symbols.number                           |         96,664 |         96,666 |    +0.0% |
