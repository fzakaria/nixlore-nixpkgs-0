From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Sun, 23 Nov 2025 13:32:37 +0000
Message-ID: <459416.rc2554082668@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.ee1f087ca267@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.ee1f087ca267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554082668
X-GitHub-Login: SomeoneSerge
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

Not necessarily a bad thing, a (`buildHost`) `patchelf` is already part of the stdenv, we don't need to bring the other variants into the build closure? 🤔
