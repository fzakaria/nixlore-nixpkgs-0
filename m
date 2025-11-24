From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 22:21:42 +0000
Message-ID: <459416.rc2557892112@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557892112
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,101 @@
> [...]
> +  # is used in the arithmetic expression, so if the value starts at zero, zero is the result of the arithmetic expression,
> +  # which results in a return code of 1 indicating an error. This is a nightmare to debug with set -e.
> +  for runpathEntry in "${origRunpathEntries[@]}"; do
> +    case $runpathEntry in
> +    # NOTE: This assumes all CUDA redistributables with stubs use cudaNamePrefix in name;
> +    # that should be safe given the redistributables are built with buildRedist, which does
> +    # this automatically.
> +    *-cuda*/lib/stubs)

the unnested output path too
