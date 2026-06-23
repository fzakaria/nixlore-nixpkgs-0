From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 20:55:13 +0000
Message-ID: <533376.rc3462876078@nixpkgs.nixlore.dev>
In-Reply-To: <533376.rc3462512040@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.rc3462512040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462876078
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

Honestly that seems fine. If there's really a case where somebody can't figure out another way, and reviewers agree, then temporarily abusing this seems fine. I can't even see any majors issue from that, other than frustration from end users.

For now I'd say let's make this identifier even more unattractive to use by adding some more `__` and `internal`, and come back to it in case it becomes a more prevalent issue.
