From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 22:40:23 +0000
Message-ID: <509450.rc3107620851@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107539193@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107539193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107620851
X-GitHub-Login: tejing1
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

The current idea of `stateVersion` is that the handling code lives forever. I don't think there's any intention of changing that with this change. It's always supposed to be valid to just keep upgrading with the same stateVersion.

If we ever get to the point where, as a project, we start to decide to make migrations mandatory, we can alter the code to leave out old version numbers. I think this is fine as is for now.
