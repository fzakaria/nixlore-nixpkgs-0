From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 00:55:52 +0000
Message-ID: <459416.rc2558158556@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557833296@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557833296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558158556
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -29,6 +29,12 @@ buildRedistHookRegistration() {
>  
>    postFixupHooks+=(fixupCudaPropagatedBuildOutputsToOut)
>    nixLog "added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks"
> +
> +  # NOTE: We need to do this in postFixup since we don't write the dependency on removeStubsFromRunpathHook until
> +  # postFixup -- recall recordPropagatedDependencies happens during fixupPhase.
> +  # NOTE: Iff is shorthand for "if and only if" -- the logical biconditional.

I mean, it bit me again which is why I think the comment is useful reminder.
