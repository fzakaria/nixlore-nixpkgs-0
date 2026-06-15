From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Mon, 15 Jun 2026 18:43:01 +0000
Message-ID: <491229.rc3415759614@nixpkgs.nixlore.dev>
In-Reply-To: <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3415759614
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -13,18 +14,32 @@
> [...]
> +    lib.importJSON ./inlang-plugins.json
> +  );
> +
> +  pnpmDepsHash-webui =
> +    if stdenv.hostPlatform.isLinux then
> +      "sha256-i+mirOEvzo4XvlPxGeNx7Em5k97b3vfRnXact1P1SeY="
> +    else
> +      "sha256-RzwOmY0NKrmT6Spw+2Ce1xYJoFRJwIvtl4gkDu/+0ck=";

Hopefully this can be dropped when switching to pnpm_11 and fetcherVersion 4.
