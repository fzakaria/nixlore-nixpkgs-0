From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sat, 25 Oct 2025 02:04:43 +0000
Message-ID: <448456.c3445474839@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3445474839
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the issue I’m seeing, the problem arises when `rocmPackages.clr{,.icd}` are included in `hardware.graphics.extraPackages` (`hardware.amdgpu.opencl.enable = true` also does this). The problematic PR is https://github.com/NixOS/nixpkgs/pull/444860, and reverting that PR’s merge atop current nixos-unstable (01f116e4df6a15f4ccdffb1bcd41096869fb385c) resolves at least the issue I am seeing.

The reproduction steps I followed when bisecting:

1. Switch to use the relevant nixpkgs in host’s NixOS config, and run e.g. `nixos-rebuild test` since we need to update `/run/opengl-driver` which is system-wide and outside the package closure.
1. Run `NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_NONSOURCE=1 nix-build -A davinci-resolve`
2. Run `./result/bin/davinci-resolve`
   1. The first run only, it will run setup flow, can just skip it. Once main UI is open, save a project with any name and quit Resolve, then proceed to restart Resolve in the next step
   2. Open up the existing project. If it hangs while loading for more than a few seconds, it is broken. If it opens, it is good.
   3. Always run `pkill -f -KILL davinci`, as it is not always good at quitting, especially when broken, and not doing so may confound future runs.

Unfortunately the commits in that PR are not atomic. I had to amend the “rename rocmcxx to rocm-toolchain” commit to eval lest most of the following commits would not eval, confounding bisecting. I was able to identify the *first* problematic commit as “rocmPackages.hipcc: don't depend on rocm-merged-llvm”, however attempting to revert that and “rocmPackages.rocm-merged-llvm: obliterate” (and fixing eval errors) alone was insufficient to resolve the issue. I’m currently reverting the whole merge in my Nixpkgs.

---

The above changes may not be the cause of all problems in this issue thread, as this issue is a bit overloaded with variety.
