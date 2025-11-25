From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 21:33:38 +0000
Message-ID: <459416.rc2561508415@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.4944bbd7ae60@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.4944bbd7ae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561508415
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -119,27 +125,76 @@ checkCudaFhsRefs() {
> [...]
> +  for outputName in $(getAllOutputNames); do
> +    hasStubs=0
> +    if find "${!outputName:?}" -mindepth 1 -type d -name stubs -print -quit | grep --silent .; then
> +      hasStubs=1
> +    fi
> +
> +    # The dependency should be recorded in both propagated-native-build-inputs and propagated-build-inputs, so the
> +    # hook is propagated regardless of which dependency array includes the stubs-providing output.

Out of date?
