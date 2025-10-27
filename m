From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Mon, 27 Oct 2025 15:57:56 +0000
Message-ID: <456065.rc2466221154@nixpkgs.nixlore.dev>
In-Reply-To: <456065.rc2465400967@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev> <456065.rc2465400967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#discussion_r2466221154
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -207,6 +207,9 @@ let
>        itinerary # added 2025-07-04
>        libquotient # added 2025-07-04
>        ;
> +
> +    kalendar = throw ""; # Added 2023-08-24
> +    kexi = throw ""; # Added 2025-08-21

The values here are irrelevant; they get mapped to `makePlasma5Throw` calls based on the name. But the script will treat them as aliases and try to add warnings, convert them to throws, drop the throws, and so on! Since these are already throws, making them syntactically so causes the script to do the right thing for 26.05 – drop them.
