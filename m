From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 08:24:12 +0000
Message-ID: <455735.rc2463312588@nixpkgs.nixlore.dev>
In-Reply-To: <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev> <455735.patch.48ce0739044b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#discussion_r2463312588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1221,85 +1203,86 @@ mapAliases {
> [...]
>    imaginer = throw "'imaginer' has been removed due to lack of upstream maintenance"; # Added 2025-08-15
>    immersed-vr = lib.warnOnInstantiate "'immersed-vr' has been renamed to 'immersed'" immersed; # Added 2024-08-11
>    inconsolata-nerdfont = lib.warnOnInstantiate "inconsolata-nerdfont is redundant. Use nerd-fonts.inconsolata instead." nerd-fonts.inconsolata; # Added 2024-11-10
>    incrtcl = tclPackages.incrtcl; # Added 2024-10-02
> -  input-utils = throw "The input-utils package was dropped since it was unmaintained."; # Added 2024-06-21
> +  inherit (beetsPackages) beets-unstable;
> +  inherit (luaPackages) fennel; # Added 2022-09-24
> +  inherit (perlPackages) pacup;

Let's change the `inherit` stuff to `beets-unstable = beetsPackages.beets-unstable;` etc. in a separate commit before, so that they will be sorted nicely as well.
