From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 12:20:32 +0000
Message-ID: <459416.rc2556083390@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2554074124@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2554074124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2556083390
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

I think this would propagate the wrong patchelf (`buildBuild`) in the cross setting. It won't break anything though because the hook still uses `patchelf` from `PATH`
