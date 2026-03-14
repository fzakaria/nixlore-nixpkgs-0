From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 21:30:57 +0000
Message-ID: <499915.rc2935853249@nixpkgs.nixlore.dev>
In-Reply-To: <499915.rc2935847730@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.rc2935847730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935853249
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenvNoCC,
> +  ...
> +}:
> +
> +let
> +  linuxSteam = callPackage ./linux.nix { inherit steam-unwrapped; };
> +in
> +stdenvNoCC.mkDerivation {

I factored the Linux FHS environment builder into `pkgs/by-name/st/steam/runtime-env.nix` and now export `buildRuntimeEnv` on Darwin by calling that helper directly. `pkgs/by-name/st/steam/darwin.nix` no longer imports `./linux.nix`, so Darwin no longer instantiates the Linux wrapper just to re-export the helper.
