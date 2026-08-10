From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 14:59:22 +0000
Message-ID: <551152.c5242026656@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#issuecomment-5242026656
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, this shaves a almost a percent off `nrLookups`

## hello.drvPath
```
NIX_SHOW_STATS=1 \
  NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate \
  --eval \
  -E \
  '(import ./. {}).hello.drvPath'
```
### Changed (8)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |      1,319,608 |      1,319,408 |    -0.0% |
| envs.elements                            |        106,266 |        106,256 |    -0.0% |
| envs.number                              |         58,685 |         58,670 |    -0.0% |
| nrExprs                                  |         84,771 |         84,752 |    -0.0% |
| nrFunctionCalls                          |         48,164 |         48,149 |    -0.0% |
| nrLookups                                |         29,610 |         29,595 |    -0.1% |
| values.bytes                             |      9,317,664 |      9,317,456 |    -0.0% |
| values.number                            |        582,354 |        582,341 |    -0.0% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          0.135 |          0.144 |    +6.5% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          0.135 |          0.144 |    +6.5% |
| time.gc                                  |          0.002 |          0.002 |    +0.0% |
| time.gcFraction                          |          0.015 |          0.014 |    -6.1% |

Unchanged (18)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| gc.totalBytes                            |     40,192,928 |     40,192,928 |    +0.0% |
| list.bytes                               |        224,384 |        224,384 |    +0.0% |
| list.concats                             |          2,781 |          2,781 |    +0.0% |
| list.elements                            |         28,048 |         28,048 |    +0.0% |
| nrAvoided                                |         95,780 |         95,783 |    +0.0% |
| nrOpUpdateValuesCopied                   |      1,177,682 |      1,177,682 |    +0.0% |
| nrOpUpdates                              |         16,975 |         16,975 |    +0.0% |
| nrPrimOpCalls                            |         29,857 |         29,857 |    +0.0% |
| nrThunks                                 |        139,248 |        139,250 |    +0.0% |
| sets.bytes                               |     26,079,048 |     26,079,048 |    +0.0% |
| sets.elements                            |      1,585,275 |      1,585,275 |    +0.0% |
| sets.number                              |         29,777 |         29,777 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |        328,209 |        328,209 |    +0.0% |
| symbols.number                           |         32,977 |         32,977 |    +0.0% |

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
### Changed (10)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |     46,624,960 |     46,468,168 |    -0.3% |
| envs.elements                            |      3,523,659 |      3,513,862 |    -0.3% |
| envs.number                              |      2,304,461 |      2,294,659 |    -0.4% |
| gc.totalBytes                            |    351,239,552 |    350,951,280 |    -0.1% |
| nrExprs                                  |      1,470,707 |      1,470,688 |    -0.0% |
| nrFunctionCalls                          |      1,936,578 |      1,926,776 |    -0.5% |
| nrLookups                                |      1,183,390 |      1,173,592 |    -0.8% |
| nrThunks                                 |      3,215,848 |      3,215,351 |    -0.0% |
| values.bytes                             |     91,600,864 |     91,436,080 |    -0.2% |
| values.number                            |      5,725,054 |      5,714,755 |    -0.2% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          1.591 |          1.653 |    +3.9% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          1.591 |          1.653 |    +3.9% |
| time.gc                                  |          0.027 |          0.026 |    -3.7% |
| time.gcFraction                          |          0.017 |          0.016 |    -7.3% |

Unchanged (16)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.bytes                               |      6,187,416 |      6,187,416 |    +0.0% |
| list.concats                             |         96,971 |         96,971 |    +0.0% |
| list.elements                            |        773,427 |        773,427 |    +0.0% |
| nrAvoided                                |      2,546,788 |      2,547,290 |    +0.0% |
| nrOpUpdateValuesCopied                   |      5,730,101 |      5,730,101 |    +0.0% |
| nrOpUpdates                              |        313,825 |        313,825 |    +0.0% |
| nrPrimOpCalls                            |        903,285 |        903,285 |    +0.0% |
| sets.bytes                               |    172,548,888 |    172,548,888 |    +0.0% |
| sets.elements                            |      9,619,722 |      9,619,722 |    +0.0% |
| sets.number                              |        776,389 |        776,389 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |      1,072,299 |      1,072,299 |    +0.0% |
| symbols.number                           |         89,795 |         89,795 |    +0.0% |
