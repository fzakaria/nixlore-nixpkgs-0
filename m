From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 15:11:21 +0000
Message-ID: <539853.rc3552709663@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.8a597f5ae61c@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.8a597f5ae61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3552709663
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/check-phase-thread-limit-hook.section.md b/doc/hooks/check-phase-thread-limit-hook.section.md
> @@ -0,0 +1,24 @@
> [...]
> +compute capacity of a builder without additional parallelism.
> +
> +Currently sets the following environment variables:
> +- [`OMP_NUM_THREADS`](https://www.openmp.org/spec-html/5.0/openmpse50.html)
> +- [`OPENBLAS_NUM_THREADS`](https://github.com/OpenMathLib/OpenBLAS/blob/e7b45174355edec1f04de1cabcf5ca6a98ea7fbc/USAGE.md#how-can-i-use-openblas-in-multi-threaded-applications)
> +- [`MKL_NUM_THREADS`](https://www.intel.com/content/www/us/en/docs/onemkl/developer-guide-linux/2023-0/mkl-domain-num-threads.html)
> +- [`BLIS_NUM_THREADS`](https://github.com/flame/blis/blob/b8b75b4e19459f5d618b57aa814ca38b1d82eb82/docs/Multithreading.md#specifying-multithreading)
> +- `VECLIB_MAXIMUM_THREADS`

If anyone finds a good documentation link about `VECLIB_MAXIMUM_THREADS`, please let me know. `joblib` is aware of this env var so i added it to the hook. From what i can tell this is apple stuff, but i don't know enough about darwin (nor do i particularly care) to judge whether this one is actually real. I decided to include it in the hook anyways, because it almost certainly doesn't hurt to have it.
