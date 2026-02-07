From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 07:55:57 +0000
Message-ID: <464258.rc2777233946@nixpkgs.nixlore.dev>
In-Reply-To: <464258.r3766588343@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.r3766588343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777233946
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-cups-driver/package.nix b/pkgs/by-name/ro/rollo-cups-driver/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  stdenv,
> +}:
> +let
> +  pname = "rollo-cups-driver";
> +  version = "1.8.4";
> +
> +  src = fetchzip {

I think you should just use `fetchurl` (no need to unpack the source here, the `unpackPhase` will do that for you).  Most other packages do this too, and it likely saves some space on the binary cache.
