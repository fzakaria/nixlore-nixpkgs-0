From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 30 Oct 2025 19:09:35 +0000
Message-ID: <437723.rc2479233351@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402954884@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402954884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2479233351
X-GitHub-Login: SomeoneSerge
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

In this case `mkDerivation` does not know which output is the dev output, an dit's not an `mkDerivation` or `getOutput` bug, it's a python ecosystem bug, where it's abusing `dev`/`propagatedBuildInputs` for the python wrapper
