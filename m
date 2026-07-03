From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Fri, 03 Jul 2026 09:45:47 +0000
Message-ID: <537799.rc3519016080@nixpkgs.nixlore.dev>
In-Reply-To: <537799.rc3517812738@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev> <537799.rc3517812738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#discussion_r3519016080
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -319,15 +319,27 @@ let
>      if config.attrPathsDisallowedForInternalUse == [ ] then
>        { }
>      else
> +      let
> +        # Similar to lib.warnOnInstantiate, but additionally allows reading `version` and `passthru`

Honestly, I don't know.

Both implementations are more like "warn on any usage except a few explicitly allowed" rather than _literally_ on instantiate, so maybe it's just an oversight or maybe it's just a confusing function name?

`pname` may be another candidate, I'm sure there are plenty others. There was some discussion on matrix about also filtering out passthru attrs too, here that'd look like adding `drv ? passthru.${name}` to the if condition.

Or we could consider replacing the "simple" `mapAttrs` with an output paths implementation instead, which would better match the _name_, if not the historical implementation.
