From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Sun, 14 Sep 2025 15:51:39 +0000
Message-ID: <442479.c3289645416@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3289645416
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of special `*RPATH` variables should be necessary? There must be a bug in set up hooks. Sorry I didn't acquaint with the posts in the issue yet, tbd
> […](#)
> On 12 September 2025 21:26:16 UTC, "nix-owners[bot]" ***@***.***> wrote: @nix-owners[bot] requested your review on: [NixOS/nixpkgs#442479](https://github.com/NixOS/nixpkgs/pull/442479) cudaPackages: patch for issue#434096.

So my understanding of what's happening is:

- the drop we see now happens at CMake install time, not link time. With NIX_DEBUG≥1, ld-wrapper.sh prints debug to stderr; CMake parses stderr for implicit link dirs/libs, misclassifies “toolchain vs non‑toolchain” paths, then generates file(RPATH_CHANGE … NEW_RPATH ""), stripping CUDA.
- Nix’s fixup/shrink-rpath only removes superfluous entries; it does not re-add what CMake has already erased. The current setup hooks don’t restore CUDA libs either (we only add /run/opengl-driver via autoAddDriverRunpath).
- The cmake setup hook in nixpkgs does not set CMAKE_INSTALL_RPATH* globally, and lots of packages set these flags themselves when needed.

I could drop the two “skip” flags (i.e. CMAKE_SKIP_INSTALL_RPATH=false and CMAKE_SKIP_RPATH=false), but keep the two that prevent the strip and make CUDA explicit (i.e. CMAKE_INSTALL_RPATH_USE_LINK_PATH=ON CMAKE_INSTALL_RPATH=${lib.makeLibraryPath [ (getLib libcublas) cuda_cudart ]}.

Alternately, the CUDA setup hook could append -DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON (and possibly extend CMAKE_INSTALL_RPATH using known CUDA components). 

This is my first PR in this repo, so if you think I'm coming at this from the wrong angle I trust your judgement. Is my breakdown of the issue incorrect?
