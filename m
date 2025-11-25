From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 01:18:33 +0000
Message-ID: <459416.rc2558201278@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557840803@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557840803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558201278
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -119,27 +125,88 @@ checkCudaFhsRefs() {
> [...]
>  }
>  
> +# Any redistributable providing stubs should set includeRemoveStubsFromRunpathHook to true -- since we don't track the
> +# contents of the redistributables, it's only included by default if there is a stubs output.
> +# This check additionally requires that any output which has a stubs directory includes a dependency on
> +# includeRemoveStubsFromRunpathHook -- that way, if *any* of them are used, the hook is brought in as well.
> +# Since includeRemoveStubsFromRunpathHook only adds the hook to whatever outputStubs resolves to, having stubs present
> +# across multiple outputs will result in an error.

Will remove
