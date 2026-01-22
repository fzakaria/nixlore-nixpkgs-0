From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages-config.nix: move custom filter of attrsets into top-level
Date: Thu, 22 Jan 2026 20:03:28 +0000
Message-ID: <481627.rc2718434383@nixpkgs.nixlore.dev>
In-Reply-To: <481627.patch.3862454a3a3e@nixpkgs.nixlore.dev>
References: <481627@nixpkgs.nixlore.dev> <481627.patch.3862454a3a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481627#discussion_r2718434383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -2216,6 +2216,49 @@ rec {
> [...]
> +    :::
> +  */
> +  recurseIntoAttrsRelease =
> +    attrs:
> +    attrs
> +    // {
> +      recurseForDerivations = false;
> +      recurseForRelease = true;

I feel like this approach doesn't scale.

I did look at something similar (configurable recursion into attrsets) a while ago, but never came around to finishing it. The idea:
- Create a `pkgs.recurseIntoAttrsWith { ... }` (and possibly deprecate `lib.recurseIntoAttrs`). The new function will have access to `config`.
- Make this function take arguments like `{ hydra = false; eval = false; search = false; }` (all default to true, if not passed)
- Create a new config option to say which "style of recursion" you want - `"hydra"`, `"eval"`, `"search"` and so on.

This has the benefit that it works with tooling that only supports `recurseForDerivations` natively, without creating new recursion scripts / entrypoints just for that purpose.
