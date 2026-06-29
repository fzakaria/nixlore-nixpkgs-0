From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Mon, 29 Jun 2026 13:10:26 +0000
Message-ID: <535702.rc3491928333@nixpkgs.nixlore.dev>
In-Reply-To: <535702.patch.77ea5f7ed3d3@nixpkgs.nixlore.dev>
References: <535702@nixpkgs.nixlore.dev> <535702.patch.77ea5f7ed3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702#discussion_r3491928333
X-GitHub-Login: infinisil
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

I suggest this:

```
docPkgs = pkgs.extend (final: prev: {
  nixos-render-docs = final.callPackage ../pkgs/by-name/ni/nixos-render-docs/package.nix { };
  nixos-render-docs-redirects = final.callPackage ../pkgs/by-name/ni/nixos-render-docs-redirects/package.nix { };
})
```

This does mean it rebuilds these packages, but:
- Only if there's a nixos-render-docs difference between what the CI-pinned version is and the current tree
- Only if CI runs the docs build
- The build(s) only takes ~30 secs, small Python packages
