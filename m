From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 05:12:00 +0000
Message-ID: <459416.rc2554660316@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554660316
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -266,6 +272,9 @@ extendMkDerivation {
>          # in typically /lib/opengl-driver by adding that
>          # directory to the rpath of all ELF binaries.
>          # Check e.g. with `patchelf --print-rpath path/to/my/binary
> +        # TODO(@connorbaker): Given we'll have stubs available, we can switch from autoPatchelfIgnoreMissingDeps to
> +        # allowing autoPatchelf to find and link against the stub files and rely on removeStubsFromRunpathHook to
> +        # automatically find and replace those references with ones to the driver link lib directory.

This should be made into an issue after merge.
