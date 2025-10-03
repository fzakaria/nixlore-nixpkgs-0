From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:37:32 +0000
Message-ID: <437723.rc2402972797@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402954884@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402954884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402972797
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

I guess that also raises the issue of whether the `lib.getOutput` family of functions should be used within dependency arrays because they will select the `.out` output specifically as a fallback, when likely they should just return the derivation as is if the output doesn't exist.
