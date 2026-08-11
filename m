From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Tue, 11 Aug 2026 12:40:20 +0000
Message-ID: <549380.rc3758006223@nixpkgs.nixlore.dev>
In-Reply-To: <549380.rc3731630610@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev> <549380.rc3731630610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#discussion_r3758006223
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipfetch/package.nix b/pkgs/by-name/ip/ipfetch/package.nix
> @@ -2,44 +2,33 @@
> [...]
>    fetchFromGitHub,
> -  bash,
> -  wget,
> -  makeWrapper,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

I agree that finalAttrs is better than rec but the package definition is not actually using finalAttrs anywhere so wouldn't it be better to remove it in this case?
