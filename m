From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 22:19:23 +0000
Message-ID: <459416.rc2557887317@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557887317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,101 @@
> [...]
> +# allowing us to always go after autoAddDriverRunpath and autoPatchelfHook.
> +removeStubsFromRunpathHookRegistration() {
> +  local postFixupHook
> +
> +  # Check if "autoFixElfFiles addDriverRunpath" is in postFixupHooks.
> +  # If it is, warn the user about it -- it does not play well with other hooks modifying the runpath and should be
> +  # unnecessary when linking against stub files (which is the only reason this setup hook would be sourced), since
> +  # the stub runpath entries are replaced with the driver link.

> does not play well

idk so suggest to drop comment
