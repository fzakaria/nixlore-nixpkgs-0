From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2025-07-16 -> 0-unstable-2025-07-18
Date: Sat, 19 Jul 2025 12:13:23 +0000
Message-ID: <426391.rc2217302472@nixpkgs.nixlore.dev>
In-Reply-To: <426391.patch.04e7d4607d27@nixpkgs.nixlore.dev>
References: <426391@nixpkgs.nixlore.dev> <426391.patch.04e7d4607d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426391#discussion_r2217302472
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -13,17 +13,23 @@ in
> [...]
>      postPatch = ''
> +      substituteInPlace requirements.txt \
> +        --replace-fail "certifi==2025.7.14" "certifi" \
> +        --replace-fail "lxml==6.0.0" "lxml" \
> +        --replace-fail "pygments==2.19.2" "pygments>=2.19" \
> +        --replace-fail "typer-slim==0.16.0" "typer"
> +
>        sed -i 's/==/>=/' requirements.txt

this should probably be done using `pythonRelaxDepsHook` instead of text substitutions
