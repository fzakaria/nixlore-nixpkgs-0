From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build x86_64-linux desktop with 32-bit pulseaudio anymore
Date: Sun, 01 Nov 2026 07:37:19 +0000
Message-ID: <581666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581666
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is such an annoying issue with such an odd edge case I am genuinely not sure what ought to be considered the root cause, nor am I sure that this isn't just something stupid I'm doing. So my apologies for the vague title...

1. I am rebuilding my desktop from staging because I need https://github.com/NixOS/nixpkgs/pull/577654 for a different machine and I build all my machines off the same nixpkgs
2. Desktop, an x86_64-linux, has `services.pulseaudio.support32Bit = true;` and `hardware.graphics.enable32Bit = true;` AND `services.pipewire = { enable = true; pulse.enable = true; };` (i don't know how many of these are necessary to reproduce this), and so finally we pull in `pkgs.pkgsi686Linux.pipewire` for `/etc/alsa/conf.d/49-pipewire-modules.conf`.
3. `pkgsi686Linux.stdenv.buildPlatform` is set to `i686-linux` even if the actual build host is `x86_64-linux`. I can't tell if this is a consequence of https://github.com/NixOS/nixpkgs/issues/212494 or if this is genuinely intended.
4.
```
/nix/store/fwjm7vnfffj70xr0qczdfcc44qnhclqm-nixos-system-clove-26.11pre-git.drv
└───/nix/store/jygv0iq5ivx1vk67ybnq0fkrwmwfl1n2-etc.drv
    └───/nix/store/vsmmzngc7811pf9lc9pvlp0938bvnh5m-etc-alsa-conf.d-49-pipewire-modules.conf.drv
        └───/nix/store/8khfggb1d3y4v6cbv6zgb1d3d36x2lvs-pipewire-1.6.11.drv
            └───/nix/store/xi54628ylkq1p50f7jx7n2d5g60nfwnd-gstreamer-1.28.8.drv
                └───/nix/store/fan8ava7lzrgjf8sfh0qmyh2i0xzl7l2-rustc-wrapper-1.99.1.drv
                    └───/nix/store/gay91w4g4bqvrlyzzx7hgk9p8z9nbgk7-rustc-1.99.1.drv
                        └───/nix/store/w6mscb7ia5jnv38zajm4jclzscz0dzly-llvm-23.1.3.drv
```
5. llvm23 as built by gcc16 reliably takes more than 4G of memory to produce `RISCVInstructionSelector.cpp.o`, which causes the build with a 32 bit compiler executable to fail with `virtual memory exhausted: Cannot allocate memory`.

So that's not good.

My obvious preference as the girl constantly beating the "cross should work" drum is to make `pkgsi686Linux` the same as a hypothetical `pkgsCross.i686-linux` with a real cross compiler, or perhaps even just the normal compiler with `-m32` shoved into the flags. I couldn't find any reference for why this wasn't the case, but based on the fact that even at the later-reverted merge commit of https://github.com/NixOS/nixpkgs/pull/303849, which claims to fix https://github.com/NixOS/nixpkgs/issues/212494, the build platform for this package is still marked as i686-linux... I'm getting the feeling this is actually intended.

Which I guess leaves us with the LLVM memory usage issue. This seems to have been reported upstream as https://github.com/llvm/llvm-project/issues/230790, so we could theoretically do something equivalent to the [netbsd workaround for this](https://github.com/NetBSD/pkgsrc-wip/commit/b996097944a8cf8a06a4e74720efc627bbdbd63d) but this is obviously not my preference. It's probably still correct to do this in general if nixpkgs is still supposed to support i686 build machines, but I would still like the other thing if it's not a huge problem.

Not sure where this leaves us, nor who is most appropriate to tag for comment. I'll ping @wolfgangwalther because of your involvement with packageset composability and since you were very helpful when I was mucking with postgresql cross, and @alyssais since you were very helpful when I was mucking with llvm cross. Hopefully we can get to the bottom of this...

Minimal repro: `nix build github:nixos/nixpkgs/master#pkgsi686Linux.llvmPackages_23.llvm`

eta: a different sufficient condition seems to be just building `pkgs.steam`, which wants the multiArch FHSEnv with gbm in it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581666
