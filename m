From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Fri, 03 Jul 2026 15:46:56 +0000
Message-ID: <537799.rc3520857129@nixpkgs.nixlore.dev>
In-Reply-To: <537799.rc3517812738@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev> <537799.rc3517812738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799#discussion_r3520857129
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

If https://github.com/NixOS/nixpkgs/pull/538143 gets positive feedback I'll follow a similar approach here and/or try to extract a common implementation (`applyOnInstantiate`?).
