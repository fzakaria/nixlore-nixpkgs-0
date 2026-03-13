From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Fri, 13 Mar 2026 15:41:10 +0000
Message-ID: <470035.rc2932064149@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735233355@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735233355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2932064149
X-GitHub-Login: RossComputerGuy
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

> My conclusion from working through this is that Intel LLVM currently diverges too far from upstream LLVM for the existing LLVM packaging infrastructure to be a good fit. In practice this fork is not a drop-in LLVM replacement. It's basically a SYCL compiler with some LLVM attached to it.
> Intel adds a number of LLVM/Clang tools, and many of them are required for basic SYCL compilation, so the package is closer to one tightly coupled application, rather than a set of independently useful components.

What's stopping from trying to get the existing LLVM infra to work out?

> Given the added complexity and current state of the split build, would you be okay with moving forward with the monolithic variant for now?
> 
> [1] Some of these patches could probably be upstreamed with some adaptation. I may look into that later, but I don't have bandwidth for that right now. [2] For scale: the monolithic build is around 5 GB total, of which ~3.3 GB is in `bin/` and ~1.5 GB is in `lib/`. If closure size becomes the main concern, I think there are simpler ways to improve that, e.g. via additional outputs or small `runCommand`-style derivations that copy out only the required artifacts.

Considering the derivation size, I don't see how the monolithic build will work out. I believe Hydra itself is limited to about 3GB, I've ran into this problem with Flutter. If you want to use the monolithic build, you're going to want to get rid of like 3GB of files. The concern there is would things actually work? You'll have to find what is not critical and have a big footprint and remove those.
