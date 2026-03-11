From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Wed, 11 Mar 2026 08:43:58 +0000
Message-ID: <495954.rc2916788246@nixpkgs.nixlore.dev>
In-Reply-To: <495954.rc2913769738@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev> <495954.rc2913769738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#discussion_r2916788246
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -684,24 +687,32 @@ rec {
> [...]
> +          hash = "sha256-unM6mfyq8MCajo8wtG/ksr4E6mQNK/A03gGIa9Fxeuc=";
> +        };
> +
> +        texContainer = texlive.pkgs.asymptote.tex;
> +        texdocContainer = texlive.pkgs.asymptote.texdoc;
> +
> +        preConfigure = ''
> +          substituteInPlace Makefile.in --replace-fail '/bin/ls' 'ls'

Good catch!
