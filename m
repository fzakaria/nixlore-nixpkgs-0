From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordbook: 0.4.0 -> 1.0.0
Date: Wed, 29 Jul 2026 18:18:12 +0000
Message-ID: <544444.rc3676983591@nixpkgs.nixlore.dev>
In-Reply-To: <544444.patch.d4aa3b61d14d@nixpkgs.nixlore.dev>
References: <544444@nixpkgs.nixlore.dev> <544444.patch.d4aa3b61d14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544444#discussion_r3676983591
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
> @@ -33,33 +50,54 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -  ];
> +  # Copy the wn submodule to subprojects/wn
> +  postPatch = ''
> +    cp -rs ${finalAttrs.wnSrc}/* subprojects/wn/
> +
> +    substituteInPlace scripts/generate-wn-db.py \
> +        --replace 'https://github.com/globalwordnet/english-wordnet/releases/download/2025-edition/english-wordnet-2025-plus.xml.gz' 'file://${wordnetData}' \
> +        --replace 'https://en-word.net/static/english-wordnet-2025-plus.xml.gz' 'file://${wordnetData}'

please use `--replace-fail`
