From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Tue, 12 Aug 2025 18:54:31 +0000
Message-ID: <431206.rc2270855010@nixpkgs.nixlore.dev>
In-Reply-To: <431206.patch.c7e08edcf076@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev> <431206.patch.c7e08edcf076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#discussion_r2270855010
X-GitHub-Login: qbisi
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

how about adding gmsh in binPath, can avoid patch?
