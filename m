From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: 2026-08-06T00-00-00Z -> 2026-09-03T13-18-01Z
Date: Mon, 14 Sep 2026 03:05:33 +0000
Message-ID: <562642.rc4001923746@nixpkgs.nixlore.dev>
In-Reply-To: <562642.rc3999690981@nixpkgs.nixlore.dev>
References: <562642@nixpkgs.nixlore.dev> <562642.rc3999690981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562642#discussion_r4001923746
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -26,20 +26,24 @@ let
> [...]
>    versionToYear = version: builtins.elemAt (lib.splitString "-" version) 0;
>  in
> -buildGoModule (finalAttrs: {
> +# Upstream's go.mod pins go 1.27.1; buildGoModule defaults to 1.26 and
> +# won't build it. Upstream regularly bumps the minimum Go version,
> +# so use buildGoLatestModule to follow along without another builder
> +# change next cycle. Let me know if this is an incorrect way to handle this.
> +buildGoLatestModule (finalAttrs: {

Fair-I had this set to your suggestion before I opened the PR. I swapped it last minute because I expected upstream to keep bumping the minimum Go version. Maybe to avoid having to touch each it each release. But it doesn't matter to me.
