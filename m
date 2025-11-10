From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Mon, 10 Nov 2025 15:04:37 +0000
Message-ID: <442886.rc2510917085@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2510917085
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

Regarding dependency management, there's issues like https://github.com/NixOS/nixpkgs/issues/215496 that are not solved by a ~_comparatively_ simple~ mere _imports_ system; the more self-contained and self-similar still suffers from that, and I don't think the (let's call it) npins style even tries to solve that problem. There's still plenty to be solved in this area.

[Modular services](https://github.com/NixOS/nixpkgs/issues/428084) is an instance of the self-contained style, but piggybacks on the NixOS and Nixpkgs dependency structure to solve its dependency management problems. When everything you do is in a submodule anyway, you tend to have a wealth of things you could import from.

I'll stop infodumping now ;)
(EDIT: but I will take questions :))
