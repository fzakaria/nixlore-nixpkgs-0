From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-plex: 1.1.0 -> 0-unstable-2026-02-12, refactor, add maintainer magicquark
Date: Wed, 29 Apr 2026 04:56:21 +0000
Message-ID: <505549.rc3158676957@nixpkgs.nixlore.dev>
In-Reply-To: <505549.rc3137687037@nixpkgs.nixlore.dev>
References: <505549@nixpkgs.nixlore.dev> <505549.rc3137687037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549#discussion_r3158676957
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
> @@ -1,51 +1,59 @@
> [...]
>    };
> +in
> +assert lib.assertMsg (unknownFamilies == [ ]) "Unknown font(s): ${toString unknownFamilies}";
> +symlinkJoin {
> +  pname = "ibm-plex";
> +  version = "0-unstable-2026-02-12";
> +  paths = fontDerivations;
> +  passthru.updateScript = ./update.py;

I have now done this.
