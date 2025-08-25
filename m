From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvdisaster: 0.79.10 -> 0.79.10-pl5, modernization, added myself as maintainer
Date: Mon, 25 Aug 2025 14:43:58 +0000
Message-ID: <435662.rc2298313461@nixpkgs.nixlore.dev>
In-Reply-To: <435662.rc2297617236@nixpkgs.nixlore.dev>
References: <435662@nixpkgs.nixlore.dev> <435662.rc2297617236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435662#discussion_r2298313461
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
> @@ -91,18 +87,28 @@ stdenv.mkDerivation rec {
> [...]
> -    platforms = platforms.linux;
> -    maintainers = [ ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.matteopacini ];
>      mainProgram = "dvdisaster";
> +    # Tests are not parallelized, and take a long time to run (2-3 hours)
> +    timeout = 86400; # 24 hours

Let's do as little as possible while also allowing the tests to run. Four hours will do, I think, but I would like to get the opinion of someone involved in Hydra's maintenance.
