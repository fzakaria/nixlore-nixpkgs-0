From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Mon, 01 Jun 2026 12:57:59 +0000
Message-ID: <524523.c4592791182@nixpkgs.nixlore.dev>
In-Reply-To: <524523@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#issuecomment-4592791182
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected saves a couple of thunks and function calls.

- **Base**: `merge-base(master, PR #524523)` (799097b59dad python3Packages.urllib3-future: 2.20.906 -> 2.21.900 (#525995))
- **Rev**:  `PR #524523` (010e8992e2a8 lib.strings: remove throwIfNot usage)

## hello.drvPath
```
NIX_SHOW_STATS=1 \
  NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate \
  --eval \
  -E \
  '(import ./. {}).hello.drvPath'
```
### Changed (9)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |      2,345,456 |      2,342,352 |    -0.1% |
| envs.elements                            |        179,280 |        179,084 |    -0.1% |
| envs.number                              |        113,902 |        113,710 |    -0.2% |
| gc.totalBytes                            |     46,289,104 |     46,280,912 |    -0.0% |
| nrFunctionCalls                          |         94,852 |         94,660 |    -0.2% |
| nrLookups                                |         71,732 |         71,730 |    -0.0% |
| nrThunks                                 |        211,870 |        211,674 |    -0.1% |
| values.bytes                             |     10,727,072 |     10,723,936 |    -0.0% |
| values.number                            |        670,442 |        670,246 |    -0.0% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          0.205 |          0.178 |   -13.1% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          0.205 |          0.178 |   -13.1% |
| time.gc                                  |          0.003 |          0.003 |    +0.0% |
| time.gcFraction                          |          0.015 |          0.017 |   +15.1% |

Unchanged (17)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.bytes                               |        513,920 |        513,920 |    +0.0% |
| list.concats                             |          4,009 |          4,009 |    +0.0% |
| list.elements                            |         64,240 |         64,240 |    +0.0% |
| nrAvoided                                |        183,098 |        183,098 |    +0.0% |
| nrExprs                                  |        111,372 |        111,380 |    +0.0% |
| nrOpUpdateValuesCopied                   |      1,110,066 |      1,110,066 |    +0.0% |
| nrOpUpdates                              |         28,051 |         28,051 |    +0.0% |
| nrPrimOpCalls                            |         69,497 |         69,497 |    +0.0% |
| sets.bytes                               |     26,424,648 |     26,424,648 |    +0.0% |
| sets.elements                            |      1,576,485 |      1,576,485 |    +0.0% |
| sets.number                              |         50,037 |         50,037 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |        398,327 |        398,327 |    +0.0% |
| symbols.number                           |         42,263 |         42,263 |    +0.0% |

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
| envs.bytes                               |     47,334,728 |     47,214,632 |    -0.3% |
| envs.elements                            |      3,551,199 |      3,543,689 |    -0.2% |
| envs.number                              |      2,365,642 |      2,358,140 |    -0.3% |
| gc.totalBytes                            |    335,091,200 |    334,857,728 |    -0.1% |
| nrAvoided                                |      2,613,420 |      2,613,240 |    -0.0% |
| nrFunctionCalls                          |      1,987,209 |      1,979,707 |    -0.4% |
| nrLookups                                |      1,305,081 |      1,304,862 |    -0.0% |
| nrThunks                                 |      3,199,109 |      3,191,779 |    -0.2% |
| values.bytes                             |     88,134,864 |     88,017,584 |    -0.1% |
| values.number                            |      5,508,429 |      5,501,099 |    -0.1% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          1.528 |          1.498 |    -1.9% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          1.528 |          1.498 |    -1.9% |
| time.gc                                  |          0.023 |          0.023 |    +0.0% |
| time.gcFraction                          |          0.015 |          0.015 |    +2.0% |

Unchanged (16)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.bytes                               |      6,362,480 |      6,362,480 |    +0.0% |
| list.concats                             |         90,562 |         90,562 |    +0.0% |
| list.elements                            |        795,310 |        795,310 |    +0.0% |
| nrExprs                                  |      1,480,690 |      1,480,706 |    +0.0% |
| nrOpUpdateValuesCopied                   |      4,862,240 |      4,862,240 |    +0.0% |
| nrOpUpdates                              |        323,399 |        323,399 |    +0.0% |
| nrPrimOpCalls                            |        964,210 |        964,210 |    +0.0% |
| sets.bytes                               |    155,632,840 |    155,632,840 |    +0.0% |
| sets.elements                            |      8,537,248 |      8,537,248 |    +0.0% |
| sets.number                              |        793,203 |        793,203 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
| symbols.bytes                            |      1,118,326 |      1,118,326 |    +0.0% |
| symbols.number                           |         97,394 |         97,394 |    +0.0% |
