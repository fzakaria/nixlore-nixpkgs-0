From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Tue, 16 Sep 2025 01:17:27 +0000
Message-ID: <442479.c3294501988@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3294501988
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wow, impressive. Cursed.
> 
> Did you figure out, in...
> 
> > Nix CMake builder expands cmake `$cmakeFlags`
> 
> ..., what does "cmake builder" refer to? At least in `cmake/setup-hook.sh` we sure do do the quoting. I'm suspecting we must be abusing some kind of a subshell, but even then xstrace should go into stderr?

Oh yeah so the CMake builder I referred to is nixpkgs’ generic CMake setup hook (`pkgs/by-name/cm/cmake/setup-hook.sh, cmakeConfigurePhase`). It uses arrays and runs: `cmake "$cmakeDir" "${flagsArray[@]}";` (the quoting there is correct).

But then the problem happens in callers that bypass this builder and invoke cmake $cmakeFlags unquoted (some external packages do this, like I saw it in `pkgs/top-level/emscripten-packages.nix`): raw `;` in list-valued -D…= splits the shell command. So this CUDA hook change moves list-valued definitions from cmakeFlags (string) to cmakeFlagsArray (array) with non-empty guards, so they remain safe both in this builder and in any downstream that might expand $cmakeFlags incorrectly. NIX_DEBUG=1 only makes the bad split obvious in xtrace but it isn’t the cause.
