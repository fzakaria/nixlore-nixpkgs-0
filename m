From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 05:03:54 +0000
Message-ID: <459416.rc2554652099@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2554082668@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2554082668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554652099
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +  makeSetupHook,
> +}:
> +makeSetupHook {
> +  name = "removeStubsFromRunpathHook";
> +  propagatedBuildInputs = [
> +    arrayUtilities.getRunpathEntries
> +    # TODO(@connorbaker): autoFixElfFiles does not propagate a dependency on patchelf despite requiring it.
> +    # Thankfully, getRunpathEntries does.

Good point, it looks like it is available by default on Linux `stdenv`s. I'll remove the TODO.
