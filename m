From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Sun, 23 Nov 2025 13:20:14 +0000
Message-ID: <459416.rc2554074124@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554074124
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -325,6 +333,37 @@ extendMkDerivation {
> [...]
> +        #
> +        #   We must add the hook to both the propagated-host-host-deps and propagated-build-build-deps to ensure the
> +        #   the hook is used regardless of whether the CUDA dependency is in nativeBuildInputs or buildInputs,
> +        #   respectively. We use the same selection logic with `__spliced` that `make-derivation.nix` uses for
> +        #   `stdenv`.
> +        #
> +        #   As an example, if `cuda_cudart` (which has stubs) was in `nativeBuildInputs`, our hook should have been
> +        #   sourced from propagated-host-host-deps:

Oh man, we've stepped on this landmine so many times already:) it's actually build-host and host-target 🙃 

One thing that comes to mind (again) is that we should stop writing this explanation from scratch every time, because 9 times out of 10 we end spreading lies, and in places where they aren't likely to be caught and fixed
