From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 30 Jun 2026 08:57:54 +0000
Message-ID: <533376.rc3497456844@nixpkgs.nixlore.dev>
In-Reply-To: <533376.rc3462512040@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.rc3462512040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3497456844
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -309,6 +309,30 @@ let
> [...]
> +  internallyDisallowedAttrPathsOverlay =
> +    final: prev:
> +    if config.attrPathsDisallowedForInternalUse == [ ] then
> +      { }
> +    else
> +      {
> +        # So that ./default.nix can add them back again outside the fixed point
> +        _beforeInternallyDisallowedAttrPathsOverlay = prev;

Just realised that this won't be an issue anyways, because the attribute doesn't exist without passing `config.attrPathsDisallowedForInternalUse`, which doesn't happen by default, so people can't rely on it :)
