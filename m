From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:33:20 +0000
Message-ID: <437723.rc2402954884@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.6f0ca9e8afd4@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.6f0ca9e8afd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402954884
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actiona/package.nix b/pkgs/by-name/ac/actiona/package.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      bluez
>      libnotify
> -    opencv
> +    (opencv.cxxdev or opencv)

Make a note about why do this.

NOTE: Specifically not using `lib.getOutput` here because it would select the `out` output of `opencv`, which changes semantics since `make-derivation` uses `lib.getDev` on the dependency arrays, which won't touch derivations with specified outputs.
