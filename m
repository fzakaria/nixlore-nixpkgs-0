From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Sat, 04 Jul 2026 22:49:25 +0000
Message-ID: <537799.rc3523961861@nixpkgs.nixlore.dev>
In-Reply-To: <537799.rc3517812738@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev> <537799.rc3517812738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#discussion_r3523961861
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

The jury's still out on whether `warnOnInstantiate` is even related to instantiation (as documented) or instead exists purely for `nix search`.

After the discussion so far on _that_ PR, I think _this_ PR doesn't need to be influenced by `warnOnInstantiate`. Therefore, I'll adapt this to an outputs-based implementation when I get chance.
