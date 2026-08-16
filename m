From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Sun, 16 Aug 2026 04:05:28 +0000
Message-ID: <550073.c5305646099@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5305646099
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757, thanks for your help.

I reproduced the problem, first with:

> firejail --noprofile --rlimit-as=$((8 * 1024 * 1024 * 1024)) nix-env -f /nix/store/84mi0wks11hjanfzbr1i4pgzfwfxn74b-source/ci/eval/chunk.nix --eval-system x86_64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 1 --arg myChunk 3455 --arg preEvalFile /nix/store/fyszp3939xava22ky8gh419dnf99wk0j-pre-eval/result.json --arg systems '[ "x86_64-linux" ]' --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/84mi0wks11hjanfzbr1i4pgzfwfxn74b-source -I /nix/store/fyszp3939xava22ky8gh419dnf99wk0j-pre-eval/result.json

where 3455 is the index of `bonfire-ember` in the `result.json` file

Here are the memory profiles (using `nixpkgs#python3Packages.memory-profiler`) of evaluating bonfire flavours **separately** with `ci/eval/chunk.nix`:
https://github.com/user-attachments/assets/a1580565-9473-4aa5-b393-aa18d4ec4ac5

This is under the 16GB recommended in the manual:
https://github.com/NixOS/nixpkgs/blob/d7d18d251d0c36d90f3a2c971e6031582c1ddd78/ci/eval/README.md?plain=1#L29

But when they get in the same chunk, and get evaluated at the very same time which is likely because they take more than a minute, their memory consumptions add up, here `bonfire-open_science` and `bonfire-social` reaches 24GiB, add the 9GiB `bonfire-ember` and you exceed 32GiB:
https://github.com/user-attachments/assets/6aee98c8-367b-4f54-a2df-3955091dc669

So I gave a try to  `--eval-profiler flamegraph`:
```bash
#!/usr/bin/env nix
#! nix shell --impure --expr ``
#! nix let nixpkgs = builtins.getFlake "nixpkgs"; in
#! nix let pkgs = import nixpkgs {}; in
#! nix [
#! nix    pkgs.inferno
#! nix    pkgs.python3Packages.memory-profiler
#! nix ]
#! nix ``
#! nix --command bash
set -eux

drv=${1-bonfire-ember}

id=$(date +%s)
export NIX_COUNT_CALLS=1
export NIX_SHOW_STATS=1
export NIX_SHOW_STATS_PATH="prof/stats.$id.json"
mkdir -p prof
mprof run \
  --output "prof/$drv.mprof.$id.dat" \
  nix eval -f. "$drv" \
  --eval-system x86_64-linux \
  --option allow-import-from-derivation false \
  --eval-profiler flamegraph \
  --eval-profiler-frequency 10 \
  --eval-profile-file "prof/$drv.nix.$id.eval"

svg=~/Downloads/"$drv.nix.$id.eval.svg"
inferno-flamegraph >"$svg" \
  --minwidth 0.5 \
  -i "prof/$drv.nix.$id.eval" \
  --flamechart
mprof plot -t "$drv" "prof/$drv.mprof.$id.dat" \
  --output "prof/$drv.mprof.$id.png"
geeqie "prof/$drv.mprof.$id.png" &
firefox "$svg" &
```
Here's the output of `./prof.sh bonfire-ember`:
https://github.com/user-attachments/assets/ac337be3-e1be-4cd4-ad19-6ea7fb61a47c
It showed me that there were no single `mixNixDeps` dependency consuming a disproportionate amount of time,
but diving a bit deeper I noticed that some dependencies consuming more than 1% where evaluated many times.

Those dependencies had all in common to use `workarounds.rustlerPrecompiled` from https://github.com/code-supply/deps_nix . Since `workarounds.rustlerPrecompiled` requires `--allow-import-from-derivation` which is not allowed in Nixpkgs, I was `overrideAttrs`ing it to avoid using it, but apparently it kept having an evaluation performance impact, I thus worked around `workarounds.rustlerPrecompiled` without using `overrideAttrs` and it dropped the memory consumption by an order of magnitude:
https://github.com/user-attachments/assets/ed06d765-edf0-4bcf-8375-0829152aa73c
