From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 09 Nov 2025 22:40:12 +0000
Message-ID: <442886.rc2508369775@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2508369775
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },

@roberth thank you so much for responding. Sorry if I am being silly or unclear, but I don't think any of what you listed helps solve my problem. If you can spare the time (and zero worries if not), have a look at the repository I linked above. I cannot see anyway to lift `sources` out of `specialArgs` because I need `{ imports = [ sources.foo.someModule ]; }`, which must infrec if it isn't injected outside of evaluation. Or otherwise manually plumb it everywhere. I am essentially trying to solve the same problem of `modulesPath`, which had to go in via `specialArgs` as well.
