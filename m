From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: unbreak
Date: Wed, 05 Nov 2025 00:16:39 +0000
Message-ID: <458647.rc2492388867@nixpkgs.nixlore.dev>
In-Reply-To: <458647.rc2492293537@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev> <458647.rc2492293537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647#discussion_r2492388867
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -30,7 +30,18 @@ let
> [...]
> +        src = treefmtNixSrc;
> +        name = "unbreak-ci-20251104";
> +        postPatch = ''
> +          substituteInPlace programs/biome.nix --replace-fail \
> +            "sha256:07qlk53lja9rsa46b8nv3hqgdzc9mif5r1nwh7i8mrxcqmfp99s2" \
> +            "sha256:1d909q6abxc3kcaqx4b9ibkfgzpwds5l8cylans8gpz0kvl3b1lz"
> +        '';
> +      };

> This formatter only seems to be used for a small amount of files, maybe just disable it for now to fix CI?

I've opened https://github.com/NixOS/nixpkgs/pull/458658
