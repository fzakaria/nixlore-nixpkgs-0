From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Wed, 05 Nov 2025 14:47:48 +0000
Message-ID: <442886.rc2494867750@nixpkgs.nixlore.dev>
In-Reply-To: <442886.rc2494697913@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev> <442886.rc2494697913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#discussion_r2494867750
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,12 +1,13 @@
>  {
>    configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
>    system ? builtins.currentSystem,
> +  specialArgs ? { },

> The unfortunate result of this approach is that the modules have to be rearchitected around `importApply`? If so, I think this wouldn't work for most modules in the wild, as they would lack the `staticArg`s.

Yes. The point of `importApply` isn't that end-users use it to import third-party modules. The point is that the third-party modules use it in the first place, so that the module doesn't depend on any (special) args. The third-party source is then expected to provide a reference to the already-applied module.
