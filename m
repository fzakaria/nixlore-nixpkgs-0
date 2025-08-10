From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Sun, 10 Aug 2025 21:51:11 +0000
Message-ID: <428568.rc2265457903@nixpkgs.nixlore.dev>
In-Reply-To: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2265457903
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -248,27 +265,55 @@ in
> [...]
> +        ++ lib.optionals cfg.database.enableVectors [
> +          "vectors"
> +        ]
> +        ++ lib.optionals cfg.database.enableVectorChord [
> +          "vector"
> +          "vchord"
> +        ];
> +        # Should we just update all extensions?

Do you mean the ones in `createExtensions`? Sure, I don't see why not (feel free to remove the comment)
