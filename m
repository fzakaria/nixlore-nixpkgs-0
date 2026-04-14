From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Tue, 14 Apr 2026 22:45:57 +0000
Message-ID: <507394.c4247679547@nixpkgs.nixlore.dev>
In-Reply-To: <507394@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#issuecomment-4247679547
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Local eval benchmarks

**Setup:** Nix 2.33.3, `NIX_SHOW_STATS=1`, x86_64-linux
**Baseline:** master at e20b3efa56c4
**PR:** a15227f45e27

**Repro:**

```bash
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate --eval -E '(import ./. {}).hello.drvPath' >/dev/null 2>/dev/null

NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate --eval --strict -E '
    (import ./nixos {
      configuration = {
        boot.loader.grub.device = "/dev/sda";
        fileSystems."/".device = "/dev/sda1";
        fileSystems."/".fsType = "ext4";
      };
    }).config.system.build.toplevel.name' >/dev/null 2>/dev/null
```

### `hello.drvPath` (~950 derivations in closure)

| metric | before | after | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 148,389 | 127,103 | -21,286 | **-14.34%** |
| nrOpUpdates | 30,776 | 30,774 | -2 | -0.01% |
| nrOpUpdateValuesCopied | 880,945 | 877,387 | -3,558 | -0.40% |
| nrThunks | 254,177 | 232,490 | -21,687 | **-8.53%** |
| envs.number | 167,994 | 147,176 | -20,818 | **-12.39%** |
| envs.bytes | 3,256,744 | 2,927,776 | -328,968 | **-10.10%** |
| sets.number | 52,019 | 52,479 | +460 | +0.88% |
| sets.bytes | 22,665,384 | 22,628,504 | -36,880 | -0.16% |
| list.bytes | 717,776 | 487,424 | -230,352 | **-32.09%** |
| list.concats | 3,410 | 3,410 | 0 | 0.00% |
| gc.totalBytes | 43,942,384 | 42,232,576 | -1,709,808 | **-3.89%** |

### NixOS toplevel eval

| metric | before | after | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 2,499,861 | 2,361,343 | -138,518 | **-5.54%** |
| nrOpUpdates | 357,716 | 340,523 | -17,193 | **-4.81%** |
| nrOpUpdateValuesCopied | 5,044,921 | 4,993,828 | -51,093 | -1.01% |
| nrThunks | 3,919,911 | 3,693,669 | -226,242 | **-5.77%** |
| envs.number | 2,889,012 | 2,732,458 | -156,554 | **-5.42%** |
| envs.bytes | 56,310,096 | 53,344,472 | -2,965,624 | **-5.27%** |
| sets.number | 829,760 | 795,641 | -34,119 | **-4.11%** |
| sets.bytes | 161,928,560 | 158,653,496 | -3,275,064 | **-2.02%** |
| list.bytes | 7,762,360 | 6,819,120 | -943,240 | **-12.15%** |
| list.concats | 102,187 | 96,803 | -5,384 | **-5.27%** |
| gc.totalBytes | 366,378,016 | 352,053,760 | -14,324,256 | **-3.91%** |
