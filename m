From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 21:31:32 +0000
Message-ID: <509450.rc3107539193@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4136583877@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4136583877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107539193
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +  mkStateVersionOption =
> +    config: name: migrations:
> +    let
> +      versions = builtins.attrNames migrations;
> +      maxVal = length versions;
> +    in
> +    mkOption {
> +      type = lib.types.ints.between 0 maxVal;

minor thing, but in this definition `0` is always a valid version. Presumably this doesn't literally mean you have to keep your version 0 handling code around forever, you're allowed to eventually start rejecting old numbers to force people to migrate? You still have to keep the old rows in the table forever, but maybe that's not so terrible a thing.

(Up to you if any of this is worth mentioning in the docs, just noting things I was confused about while reading.)
