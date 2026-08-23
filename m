From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sun, 23 Aug 2026 12:09:38 +0000
Message-ID: <554625.rc3838460235@nixpkgs.nixlore.dev>
In-Reply-To: <554625.rc3836619626@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.rc3836619626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3838460235
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -410,8 +410,13 @@ in
> [...]
> -      i2pdCheckedConfig = gen "placeholder";
> +      i2pdConfig = gen "id" cfg.settings;
> +      # i2pd has no parse-only mode and requires a transport during startup.
> +      i2pdCheckedConfig = gen "placeholder" (
> +        lib.recursiveUpdate cfg.settings {
> +          ntcp2.enabled = true;
> +        }
> +      );

I'm getting less and less sure that having this check around is a good thing if it comes with these kinds of conditions.

Could you wrap the extra config in a `lib.optionalAttrs` that only activates when we recognize that the yggrdrasil transport is enabled, and a small comment containing the gist of your comment above it? That way, we can keep the config as pristine as possible during checks while still letting this edgecase through.

It would probably also be helpful for downstream users to have some sort of `doCheck` option to opt out of the entire check, but that can be left for another PR if you don't want to deal with it.
