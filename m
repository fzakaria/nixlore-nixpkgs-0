From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.15.1 -> 0.17.0
Date: Fri, 29 Aug 2025 13:06:09 +0000
Message-ID: <438110.rc2310116874@nixpkgs.nixlore.dev>
In-Reply-To: <438110.rc2309317746@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev> <438110.rc2309317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110#discussion_r2310116874
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      installShellFiles
>      makeWrapper
> +    perl

It shouldn't be trying to build openssl. That means the `vendored` feature is enabled for some reason. 
I think this is an issue with `xtask` (which may have `vendored` enabled by default), I'll look into it later.
