From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sunshine: modernize, remove `cudatoolkit`
Date: Wed, 08 Jul 2026 07:35:15 +0000
Message-ID: <539485.rc3542082857@nixpkgs.nixlore.dev>
In-Reply-To: <539485.rc3542063886@nixpkgs.nixlore.dev>
References: <539485@nixpkgs.nixlore.dev> <539485.rc3542063886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539485#discussion_r3542082857
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -277,9 +274,9 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    env = {
>      # needed to trigger CMake version configuration
> -    BUILD_VERSION = "${finalAttrs.version}";
> +    BUILD_VERSION = finalAttrs.version;
>      BRANCH = "master";
> -    COMMIT = "";
> +    COMMIT = finalAttrs.src.rev;

Yeah, given limitations of `fetchFromGitHub` it's not actually possible to get the commit rev at eval time, so here we can just use the tag. better than nothing for sure.
