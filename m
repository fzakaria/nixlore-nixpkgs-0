From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 11 Mar 2026 06:44:39 +0000
Message-ID: <470035.rc2916243985@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735233355@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735233355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2916243985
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

@RossComputerGuy I spent a good chunk of the last few weeks trying to get the standalone/split build working.

I now have a version that is *technically* working, but after getting it into shape I don't think it is a good tradeoff for nixpkgs at the moment. If you want to take a look, here's the current code: https://github.com/kilyanni/intel-nix/blob/main/src/llvm-alt/standalone.nix

In short, compared to the monolithic build, the split build:

- requires ~12 additional patch files to make Intel's LLVM projects build standalone [1]
- is roughly 2–3x larger in terms of Nix LoC
- does reduce closure sizes for downstream packages such as oneMath [2]
- can save Hydra build time, since `libllvm` can be shared between the L0/ROCm/CUDA variants

However, it still has a number of rough edges and buggy edge cases, and overall it is substantially more complex and brittle than the monolithic variant. At this point I don't think that extra maintenance burden is justified.

My conclusion from working through this is that Intel LLVM currently diverges too far from upstream LLVM for the existing LLVM packaging infrastructure to be a good fit. In practice this fork is not a drop-in LLVM replacement. It's basically a SYCL compiler with some LLVM attached to it.
Intel adds a number of LLVM/Clang tools, and many of them are required for basic SYCL compilation, so the package is closer to one tightly coupled application, rather than a set of independently useful components.

On cross compilation: I agree that supporting it would be nice, but I don't think it should block us from packaging the primary use case in the form that upstream supports today, especially when the split approach is still fragile.

Given the added complexity and current state of the split build, would you be okay with moving forward with the monolithic variant for now?

[1] Some of these patches could probably be upstreamed with some adaptation. I may look into that later, but I don't have bandwidth for that right now.  
[2] For scale: the monolithic build is around 5 GB total, of which ~3.3 GB is in `bin/` and ~1.5 GB is in `lib/`. If closure size becomes the main concern, I think there are simpler ways to improve that, e.g. via additional outputs or small `runCommand`-style derivations that copy out only the required artifacts.
