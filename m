From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchTraefikPlugin: init
Date: Mon, 25 Aug 2025 15:50:55 +0000
Message-ID: <436805.rc2298475331@nixpkgs.nixlore.dev>
In-Reply-To: <436805.patch.eb03b576749c@nixpkgs.nixlore.dev>
References: <436805@nixpkgs.nixlore.dev> <436805.patch.eb03b576749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436805#discussion_r2298475331
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, fetchzip }:
> +
> +lib.makeOverridable (

Instead of `lib.makeOverridable`, please use `lib.extendMkDerivation` in order to get the correct `overrideAttrs` support. CC @ShamrockLee if you need some assistance with it, but [the docs](https://noogle.dev/f/lib/extendMkDerivation) are pretty good. 

In this case, `constructDrv` would be set to `fetchzip`, I believe.
