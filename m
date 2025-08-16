From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Sat, 16 Aug 2025 10:44:35 +0000
Message-ID: <431206.rc2280352585@nixpkgs.nixlore.dev>
In-Reply-To: <431206.rc2270855010@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev> <431206.rc2270855010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#discussion_r2280352585
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -139,12 +146,19 @@ freecad-utils.makeCustomizable (
> [...]
> -      "\${gappsWrapperArgs[@]}"
> -    ];
> +    qtWrapperArgs =
> +      let
> +        binPath = lib.makeBinPath [
> +          libredwg
> +          which # for locating tools
> +        ];

(gmsh is also probably not reproducible considering the info it collects here. But that is not my concern currently.)
