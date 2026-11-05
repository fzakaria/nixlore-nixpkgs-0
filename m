From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planetblupi: init at 1.16.0-beta1
Date: Thu, 05 Nov 2026 19:05:25 +0000
Message-ID: <583741.rc4484783626@nixpkgs.nixlore.dev>
In-Reply-To: <583741.patch.8d88a2715d64@nixpkgs.nixlore.dev>
References: <583741@nixpkgs.nixlore.dev> <583741.patch.8d88a2715d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583741#discussion_r4484783626
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl-kitchensink/package.nix b/pkgs/by-name/sd/sdl-kitchensink/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  SDL2,
> +  buildShared ? !stdenv.hostPlatform.isStatic,
> +  buildStatic ? stdenv.hostPlatform.isStatic,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sdl-kitchensink";
> +  version = "1.0.13";

Noting here: 2.x is available, but `planetblupi` needs the 1.x API. Since that is the only consumer of this, I think that should be fine for now?
