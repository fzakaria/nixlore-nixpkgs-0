From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 00:54:19 +0000
Message-ID: <459416.rc2558155745@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557887317@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557887317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558155745
X-GitHub-Login: ConnorBaker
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

Will remove comment since logged message should suffice.
