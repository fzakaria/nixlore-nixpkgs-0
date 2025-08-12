From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Tue, 12 Aug 2025 19:32:01 +0000
Message-ID: <431206.rc2270971756@nixpkgs.nixlore.dev>
In-Reply-To: <431206.rc2270855010@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev> <431206.rc2270855010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#discussion_r2270971756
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

i tried, not quite - it will make the "get gmsh version" popup dialog fail with a nasty error message, despite gmsh actually being present. Because that checks whether it has an absolute path.
