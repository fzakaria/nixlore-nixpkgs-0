From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Sat, 14 Mar 2026 02:23:25 +0000
Message-ID: <470035.rc2934519281@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735233355@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735233355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2934519281
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,331 @@
> [...]
> +      rocmGpuTargets
> +      nativeCpuSupport
> +      ;
> +  };
> +in
> +# Tip: This build plays nice with ccacheStdenv.
> +#      Replace stdenv here to make debugging less tedious.
> +stdenv.mkDerivation (finalAttrs: {

TL;DR: Split builds do work, but due to upstream divergence from vanilla LLVM it adds more complexity than it removes. As it stands right now, I do not think it's worth it, though it's worth revisiting at a later point.
Monolithic should just about work with Hydra, as all outputs individually are <4GB.

More detail:

> What's stopping from trying to get the existing LLVM infra to work out?

I built a working version using the existing infra, but the maintenance burden is enormous:

- Intel's tools assume a monolithic layout; splitting them causes endless tool-lookup and linkage bugs.
- Testing fixes across L0, CUDA, and ROCm requires multi-hour rebuilds of downstream packages (e.g., oneDNN) multiplied across several platforms. (and since fixes cause the compiler path to change, ccache doesn't help)
- The necessary CMake patches are highly brittle and break regularly on updates
- Benign Nixpkgs' upstream LLVM infra changes can somewhat easily break intel-llvm due to the amount of divergence

In my opinion, it's too fragile for Nixpkgs right now. If I find the time to make the patchset upstreamable and manage to get it merged, it'd be worth revisiting. As it stands right now though, I think the maintenance burden would not be justified.

> Considering the derivation size, I don't see how the monolithic build will work out. I believe Hydra itself is limited to about 3GB, I've ran into this problem with Flutter.

Hydra Limit [is 4GB](https://github.com/NixOS/infra/blob/8a7701afce13597582b9743a62f22caeee88c871/build/hydra.nix#L116) right now. If I understand Hydra correctly, that should apply to all outputs individually. Right now that should mean all outputs are individually under the limit.

> If you want to use the monolithic build, you're going to want to get rid of like 3GB of files. The concern there is would things actually work? You'll have to find what is not critical and have a big footprint and remove those.

The biggest file is clang itself at around 200MB, and that one kinda has to stay ^^'

Though there isn't a single culprit, it's death by a thousand cuts. Currently `LLVM_BUILD_LLVM_DYLIB`/`LLVM_LINK_LLVM_DYLIB` are broken upstream inflating library and binary size.
