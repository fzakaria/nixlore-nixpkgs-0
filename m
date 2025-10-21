From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki,anki-bin,anki-utils,anki-sync-server,ankiAddons: mv to pkgs/by-name
Date: Tue, 21 Oct 2025 13:04:54 +0000
Message-ID: <454102.rc2448174056@nixpkgs.nixlore.dev>
In-Reply-To: <454102.patch.385547cc9aff@nixpkgs.nixlore.dev>
References: <454102@nixpkgs.nixlore.dev> <454102.patch.385547cc9aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454102#discussion_r2448174056
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13198,13 +13198,10 @@ with pkgs;
> [...]
> -  anki-utils = callPackage ../games/anki/addons/anki-utils.nix { };
> -  ankiAddons = recurseIntoAttrs (callPackage ../games/anki/addons { });
> -  anki-bin = callPackage ../games/anki/bin.nix { };
> -  anki-sync-server = callPackage ../games/anki/sync-server.nix { };
> +  anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
> +  ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
> +  anki-bin = callPackage ../by-name/an/anki/bin.nix { };
> +  anki-sync-server = callPackage ../by-name/an/anki/sync-server.nix { };

It looks to me like `anki-bin` and `anki-sync-server` have no paths pointing at any of the other files - that means they can go into their own `by-name/an/anki-{bin,sync-server}` folders.
