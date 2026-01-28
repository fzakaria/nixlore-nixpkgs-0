From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 16:10:40 +0000
Message-ID: <470035.rc2737387756@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735233355@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735233355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2737387756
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

I tried that before, however the issue is that Intel pretty strongly assumes a monolithic build.
The existing LLVM derivation wants to build everything standalone, however Intel has various co-dependencies.
It also assumes that all outputs are in one directory (which is why this derivation does the `symlinkJoin` over everything).
IIRC there were things like clang tools being called inside libllvm, which would be a cyclic dep as far as nix is concerned.

It could potentially be done with some more patching, but it'd be quite brittle.
My last attempts ended in failure, though I'll have enough time on my hands to try again in a few weeks.
