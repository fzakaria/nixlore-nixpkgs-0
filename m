From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: add plugin support
Date: Fri, 24 Oct 2025 13:43:16 +0000
Message-ID: <450849.rc2460546962@nixpkgs.nixlore.dev>
In-Reply-To: <450849.patch.625ceffaa516@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev> <450849.patch.625ceffaa516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849#discussion_r2460546962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -246,11 +247,19 @@ let
> [...]
> +      # also passed to compose derivation
> +      pluginsWithoutCompose =
>          lib.optionals buildxSupport [ docker-buildx ]
> -        ++ lib.optionals composeSupport [ docker-compose ]
>          ++ lib.optionals sbomSupport [ docker-sbom ]
> -        ++ lib.optionals initSupport [ docker-init ];
> +        ++ lib.optionals initSupport [ docker-init ]
> +        ++ extraPlugins;

I don't think we have by default then any cache for docker-compose anymore.
