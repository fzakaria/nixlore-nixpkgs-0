From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-plex: 1.1.0 -> 0-unstable-2026-02-12, refactor, add maintainer magicquark
Date: Fri, 24 Apr 2026 12:31:41 +0000
Message-ID: <505549.rc3137687037@nixpkgs.nixlore.dev>
In-Reply-To: <505549.patch.8f923979aa87@nixpkgs.nixlore.dev>
References: <505549@nixpkgs.nixlore.dev> <505549.patch.8f923979aa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549#discussion_r3137687037
X-GitHub-Login: ners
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

Would it be useful to passthru the `fontDerivations` as well? This way we could access individual families through `ibm-plex.${family}`.
