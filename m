From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 22:29:05 +0000
Message-ID: <459416.rc2557910172@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557910172
X-GitHub-Login: SomeoneSerge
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

It is declared and used as an array, I don't think there's any abuse here
