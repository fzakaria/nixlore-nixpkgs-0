From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 30 Oct 2025 05:31:17 +0000
Message-ID: <437723.rc2476470732@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402954884@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402954884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2476470732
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

Remember mkDerivation tries to get the dev output of all dependency arrays, no need to do it manually
