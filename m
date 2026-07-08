From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sunshine: modernize, remove `cudatoolkit`
Date: Wed, 08 Jul 2026 07:31:49 +0000
Message-ID: <539485.rc3542063886@nixpkgs.nixlore.dev>
In-Reply-To: <539485.patch.023e25b47777@nixpkgs.nixlore.dev>
References: <539485@nixpkgs.nixlore.dev> <539485.patch.023e25b47777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539485#discussion_r3542063886
X-GitHub-Login: ap-1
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

upstream sets the actual commit SHA, but i suppose this is better than leaving it empty
