From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 21:22:38 +0000
Message-ID: <472483.rc2636338934@nixpkgs.nixlore.dev>
In-Reply-To: <472483.patch.3551e47e3b3c@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev> <472483.patch.3551e47e3b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483#discussion_r2636338934
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pkg-config,
> +  wrapGAppsHook3,
> +  gtk3,
> +  openssl,
> +  xdotool,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

consider using finalAttrs: https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fixed-point-arguments.chapter.md

although I'm not sure if its technically required, it seems like most packages are using it nowadays. 

see here for an example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/on/oniux/package.nix
