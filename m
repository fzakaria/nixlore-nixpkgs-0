From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Wed, 26 Nov 2025 01:31:10 +0000
Message-ID: <459416.rc2562367964@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2561506291@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2561506291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2562367964
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -119,27 +125,76 @@ checkCudaFhsRefs() {
> [...]
> +  local -i hasStubs
> +  local -i hasRemoveStubsFromRunpathHook
> +  local -a outputNamesWronglyExcludingHook=()
> +  local -a outputNamesWronglyIncludingHook=()
> +
> +  for outputName in $(getAllOutputNames); do
> +    hasStubs=0
> +    if find "${!outputName:?}" -mindepth 1 -type d -name stubs -print -quit | grep --silent .; then

Updated in 4944bbd7ae604d82e48c5f894abe89e67b5d20f5 to check if the output name is `stubs`.
