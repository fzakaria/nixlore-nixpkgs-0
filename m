From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 17:56:11 +0000
Message-ID: <437723.rc2402834690@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402834690
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -0,0 +1,484 @@
> [...]
> +        else
> +          intersectLists outputs finalAttrs.passthru.expectedOutputs;
> +
> +      # Enforcing a size limitation on the out output lets us detect if we forgot to
> +      # move something into the bin or lib output.
> +      # This should be overridden by packages where we must keep more in `out`.
> +      # TODO(@connorbaker): This doesn't seem to be working, or at least, isn't triggered when using `--rebuild`.
> +      outputChecks.out.maxSize = 128 * 1024; # 128 KiB

Remove this and open an issue.
