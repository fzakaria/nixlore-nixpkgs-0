From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sat, 25 Apr 2026 07:59:04 +0000
Message-ID: <489889.c4318500864@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-4318500864
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval stats comparison, practical proof we do not double evaluate pkgs.

nix-instantiate stats: `master` vs `PR #489889`

(Try yourself with `nix run github:hsjobeki/nix-eval-diff -- --pr 489889`)

- **Base**: `master` (dc66b370e various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 4) (#494402))
- **Rev**:  `PR #489889` (edc93501c nixos/nixpkgs.config: use mkDefault for _module.args.docPrefix)

## hello.drvPath
```
NIX_SHOW_STATS=1 \
  NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate \
  --eval \
  -E \
  '(import ./. {}).hello.drvPath'
```
### Changed (19)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |      3,294,440 |      3,297,024 |    +0.1% |
| envs.elements                            |        241,713 |        241,918 |    +0.1% |
| envs.number                              |        170,092 |        170,210 |    +0.1% |
| gc.totalBytes                            |     49,271,136 |     49,257,328 |    -0.0% |
| list.concats                             |          3,424 |          3,426 |    +0.1% |
| nrAvoided                                |        212,759 |        212,884 |    +0.1% |
| nrExprs                                  |        111,256 |        111,373 |    +0.1% |
| nrFunctionCalls                          |        150,111 |        150,208 |    +0.1% |
| nrLookups                                |        137,982 |        138,065 |    +0.1% |
| nrOpUpdateValuesCopied                   |      1,122,085 |      1,121,263 |    -0.1% |
| nrOpUpdates                              |         30,849 |         30,869 |    +0.1% |
| nrThunks                                 |        272,454 |        272,660 |    +0.1% |
| sets.bytes                               |     27,101,416 |     27,088,864 |    -0.0% |
| sets.elements                            |      1,615,621 |      1,614,775 |    -0.1% |
| sets.number                              |         52,145 |         52,186 |    +0.1% |
| symbols.bytes                            |        394,460 |        394,257 |    -0.1% |
| symbols.number                           |         41,886 |         41,865 |    -0.1% |
| values.bytes                             |     11,625,008 |     11,622,208 |    -0.0% |
| values.number                            |        726,563 |        726,388 |    -0.0% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          0.424 |          0.212 |   -50.1% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          0.424 |          0.212 |   -50.1% |
| time.gc                                  |          0.006 |          0.003 |   -50.0% |
| time.gcFraction                          |          0.014 |          0.014 |    +0.1% |

Unchanged (7)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| list.bytes                               |        722,048 |        722,184 |    +0.0% |
| list.elements                            |         90,256 |         90,273 |    +0.0% |
| nrPrimOpCalls                            |        114,391 |        114,429 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |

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
### Changed (11)

| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| gc.totalBytes                            |    366,260,192 |    366,192,816 |    -0.0% |
| list.bytes                               |      7,712,864 |      7,712,616 |    -0.0% |
| list.elements                            |        964,108 |        964,077 |    -0.0% |
| nrExprs                                  |      1,469,671 |      1,469,373 |    -0.0% |
| nrOpUpdateValuesCopied                   |      5,047,051 |      5,044,539 |    -0.0% |
| sets.bytes                               |    161,949,112 |    161,901,744 |    -0.0% |
| sets.elements                            |      8,877,442 |      8,874,417 |    -0.0% |
| symbols.bytes                            |      1,108,268 |      1,107,898 |    -0.0% |
| symbols.number                           |         96,614 |         96,575 |    -0.0% |
| values.bytes                             |    100,276,192 |    100,259,504 |    -0.0% |
| values.number                            |      6,267,262 |      6,266,219 |    -0.0% |

Timing / non-deterministic (6)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| cpuTime                                  |          2.495 |          2.335 |    -6.4% |
| gc.cycles                                |              1 |              1 |    +0.0% |
| gc.heapSize                              |    402,915,328 |    402,915,328 |    +0.0% |
| time.cpu                                 |          2.495 |          2.335 |    -6.4% |
| time.gc                                  |          0.039 |          0.035 |   -10.3% |
| time.gcFraction                          |          0.016 |          0.015 |    -4.1% |

Unchanged (15)
| Stat                                     |           Base |            Rev |    Delta |
|------------------------------------------|----------------|----------------|----------|
| envs.bytes                               |     56,353,384 |     56,356,536 |    +0.0% |
| envs.elements                            |      4,150,496 |      4,150,786 |    +0.0% |
| envs.number                              |      2,893,677 |      2,893,781 |    +0.0% |
| list.concats                             |        101,197 |        101,207 |    +0.0% |
| nrAvoided                                |      3,080,807 |      3,080,986 |    +0.0% |
| nrFunctionCalls                          |      2,503,013 |      2,503,083 |    +0.0% |
| nrLookups                                |      1,693,855 |      1,693,960 |    +0.0% |
| nrOpUpdates                              |        356,483 |        356,535 |    +0.0% |
| nrPrimOpCalls                            |      1,353,703 |      1,353,742 |    +0.0% |
| nrThunks                                 |      3,909,081 |      3,909,368 |    +0.0% |
| sets.number                              |        829,585 |        829,628 |    +0.0% |
| sizes.Attr                               |             16 |             16 |    +0.0% |
| sizes.Bindings                           |             24 |             24 |    +0.0% |
| sizes.Env                                |              8 |              8 |    +0.0% |
| sizes.Value                              |             16 |             16 |    +0.0% |
