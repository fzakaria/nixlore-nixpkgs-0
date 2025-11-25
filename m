From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 00:51:22 +0000
Message-ID: <459416.rc2558148922@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557910172@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557910172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558148922
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,101 @@
> [...]
> +  for postFixupHook in "${postFixupHooks[@]}"; do
> +    if [[ $postFixupHook == "autoFixElfFiles addDriverRunpath" ]]; then
> +      nixLog "discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when" \
> +        "linking against stub files!"
> +    fi
> +  done
> +
> +  # NOTE: We assume postFixupHooks is an array to abuse calling convention, allowing us to call the higher-order

I was thinking of `phases` that doesn't allow spaces, hooks are fine: https://github.com/NixOS/nixpkgs/blob/4618896043f5a709735bade97033b22fc0b1019c/doc/stdenv/stdenv.chapter.md?plain=1#L581.

Will remove.
