From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Mon, 29 Jun 2026 14:04:05 +0000
Message-ID: <535702.rc3492275539@nixpkgs.nixlore.dev>
In-Reply-To: <535702.rc3491928333@nixpkgs.nixlore.dev>
References: <535702@nixpkgs.nixlore.dev> <535702.rc3491928333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702#discussion_r3492275539
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -38,6 +38,15 @@ let
> [...]
> +  # nixos-render-docs and nixos-render-docs-redirects
> +  # Should be used from tree to build the matching in-tree documentation
> +  currentPkgs = import ../. { inherit system; };
> +  docPkgs = pkgs.extend (
> +    _final: _prev: {
> +      inherit (currentPkgs) nixos-render-docs nixos-render-docs-redirects;
> +    }
> +  );

This addresses the "rebuild the world" issue without needing to filter for "primary" branches. Nice!

However, one downside is that master's `nixos-render-docs` package would need to maintain compatibility with _both_ master's inputs and the ci-pinned inputs.

That's probably a non-issue in practice, but worth considering as (theoretically) it could lead to unexpected and confusing CI errors in PRs that affect `nixos-render-docs` itself.
