From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sun, 17 Aug 2025 07:34:53 +0000
Message-ID: <434327.rc2280767136@nixpkgs.nixlore.dev>
In-Reply-To: <434327.patch.02e44a75c8b9@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev> <434327.patch.02e44a75c8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#discussion_r2280767136
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -40,26 +40,27 @@
>    nix-update-script,
>  }:
>  let
> -  inherit (python311Packages)
> +  pythonDeps = with python3Packages; [

careful. You are mixing qt5 and qt6 here (shiboken2 / shiboken6).
The old version was an inherit, with `lib.optionals` in `buildInputs`. Either you mve the optional here, or you keep the `inherit` here and don't `++` in buildInputs. Currently a bunch of stuff is doubled, some of which in dangerous ways.
