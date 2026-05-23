From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:08:18 +0000
Message-ID: <461881.rc3293484218@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293484218
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +      runtimeBins = [
> +        # Required by old LWJGL versions
> +        xrandr
> +        mesa-demos # For glxinfo
> +      ]
> +      ++ additionalBinaries;
> +    in

Ideally, I would define these as derivation attrs, and then access them via the `finalAttrs` fixpoint. That'd allow more granular end-user overrides. However, I don't think `symlinkJoin` currently supports `finalAttrs`.
