From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 13:38:58 +0000
Message-ID: <544735.rc3683138213@nixpkgs.nixlore.dev>
In-Reply-To: <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev> <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#discussion_r3683138213
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    (callPackage ./flatpak-json2yaml.nix { inherit src version; })
> +    (callPackage ./flatpak-node-generator.nix { inherit src version; })
> +    (callPackage ./flatpak-pip-generator.nix { inherit src version; })
> +    (callPackage ./flatpak-poetry-generator.nix { inherit src version; })
> +  ]
> +  ++ lib.optionals withoutPython [
> +    (callPackage ./flatpak-deno-generator.nix { inherit src version; })
> +  ];

It feels odd that "without python" would be the flag that "enables deno".

I'm sure there's more to it than that, but I can't see `withoutPython` being propagated anywhere else (e.g. to disable python support) so I think this would benefit from clearer self-documenting naming and/or explanatory comments.
