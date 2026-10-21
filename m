From: "mgnsk" <mgnsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11: nvidia-smi segfaults on start since patchelf 0.19.2
Date: Wed, 21 Oct 2026 11:50:31 +0000
Message-ID: <576412.c6315195935@nixpkgs.nixlore.dev>
In-Reply-To: <576412@nixpkgs.nixlore.dev>
References: <576412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576412#issuecomment-6315195935
X-GitHub-Login: mgnsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't limited to nvidia: `autoPatchelfHook` hits the same bug, so the nvidia-specific fix in #576397 won't cover other packages.

`auto-patchelf` runs `patchelf --set-interpreter` and then `patchelf --set-rpath` as two separate invocations ([L406](https://github.com/NixOS/nixpkgs/blob/02c087f3fe673c9e317f206a627cb6b910336dbe/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py#L406), [L488](https://github.com/NixOS/nixpkgs/blob/02c087f3fe673c9e317f206a627cb6b910336dbe/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py#L488)). That's the order NixOS/patchelf#674 reports as broken, so any non-PIE executable patched by the hook can end up with the overlapping `LOAD` layout. I hit it with REAPER 7.82 (`reaper` from 9Prestidigitator/reaper-flake, a plain `autoPatchelfHook` package). It segfaults in `dl_main` on nixos-unstable 09063bd and 02c087f:
```
patchelf 0.19.2 (autoPatchelfHook output)
  LOAD     0x000000 0x3ff000 0x003e58 RW     <- up to 0x402e58
  LOAD     0x001254 0x400254 0xc0a56d R E    <- overlaps
  DYNAMIC  0x003c18 0x402c18 0x000240 RW     <- mapped r-x, ld.so faults writing DT_DEBUG
```
Also:
- The same two calls with patchelf 0.15.2 give a working binary, with `.dynamic` on its own RW page.
- Upstream patchelf master at 3e996dbef1, which includes NixOS/patchelf#672, also gives a non-overlapping layout, and REAPER starts. So bumping nixpkgs' patchelf to include #672 should fix the `autoPatchelfHook` cases too.
- Until then, a workaround for `autoPatchelfHook` packages: `patchelfFlags = [ "--page-size" "2097152" ];`. The hook passes these flags through to patchelf (`--extra-args`). 2 MiB matched the binary's own `LOAD` alignment, and REAPER then starts.

AI disclosure: investigated with Claude Code (Claude Opus 5.5). I ran the reproductions above on my machine.
