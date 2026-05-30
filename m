From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 21:37:19 +0000
Message-ID: <509450.rc3329355102@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3329298655@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3329298655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329355102
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,119 @@ rec {
> [...]
> +    `system.stateVersion`.
> +
> +    When using this function, don't forget to add the option's value to
> +    `system.moduleStateRevisions."your.module.stateRevision"` when your module is
> +    enabled.
> +  */
> +  mkStateRevisionOption =
> +    config: name: migrations:

I think we need the `stateVersion` variant, otherwise we end up with the layer violation pointed out in [below](https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329320126)
