From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 20:15:38 +0000
Message-ID: <459416.rc2557605109@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2554083317@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2554083317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557605109
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,80 @@
> +# shellcheck shell=bash
> +
> +# Only run the hook from depsBuildBuild when strictDeps is set
> +if [[ -n ${removeStubsFromRunpathHookOnce-} ]]; then
> +  nixDebugLog "skipping sourcing removeStubsFromRunpathHook.bash (hostOffset=${hostOffset:-0}) (targetOffset=${targetOffset:-0})" \

Ah, that's not an emoticon, you meant the parameter default. When `strictDeps` is false or unset, everything is essentially the same offset -- IIRC zero is correct (or fine) since there's no distinction.
