From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Mon, 10 Nov 2025 14:55:50 +0000
Message-ID: <442886.rc2510882977@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2510882977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },

I think we've exhausted the straightforward options.
- `specialArgs`
- self-contained modules (multiple ways), but somewhat "centralizes" your indirections

In terms of straightforward uses of the module system that's about it. There's probably things that could be done, building dependency management on top of the module system, or into it, but I'm not sure that's what we want to discuss (idk).

When I spoke of anti-modular patterns that's in the context of wanting to publish and distribute modules in a specific self-contained way that's congruent with what people expect from e.g. a module inside a flake.

I don't think that's necessarily what you want to achieve. Generally with something like npins you're looking at composing less self-contained stuff that you wire up yourself, where e.g. you provide your own [`pkgs`](https://github.com/nix-community/nix-index-database/blob/15c5451c63f4c612874a43846bfe3fa828b03eee/default.nix#L1) instead of relying on your dependency's lock (or flakes dependency injection).

When doing things this way, you as end consumer are responsible for more of the wiring, and you're not meant to "export" that wiring anyway, so `specialArgs` is not such a big deal.
