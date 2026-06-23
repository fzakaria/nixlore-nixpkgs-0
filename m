From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 19:48:23 +0000
Message-ID: <533376.rc3462512040@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462512040
X-GitHub-Login: MattSturgeon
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

My gut is telling me that someone will at some point try to use `_beforeInternallyDisallowedAttrPathsOverlay.foo` in their package to workaround `foo` being disallowed internally...

Hopefully that'll be caught in review, but maybe we should add something to nixpkgs-vet[^1] 🤔 

Beyond the scope of this PR, unless there's some way I can't think of to truly hide `_beforeInternallyDisallowedAttrPathsOverlay` from callPackage.

[^1]: if and when it ever becomes a genuine issue
