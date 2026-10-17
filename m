From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: fix graphviz filter, use lib.getExe
Date: Sat, 17 Oct 2026 15:59:52 +0000
Message-ID: <574749.rc4303363509@nixpkgs.nixlore.dev>
In-Reply-To: <574749.patch.c6d31ac934dc@nixpkgs.nixlore.dev>
References: <574749@nixpkgs.nixlore.dev> <574749.patch.c6d31ac934dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574749#discussion_r4303363509
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
> @@ -232,12 +232,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -        sed -e "s|dot|${graphviz}/bin/dot|g" \
> -            -e "s|neato|${graphviz}/bin/neato|g" \
> -            -e "s|twopi|${graphviz}/bin/twopi|g" \
> -            -e "s|circo|${graphviz}/bin/circo|g" \
> -            -e "s|fdp|${graphviz}/bin/fdp|g" \
> -            -i "asciidoc/resources/filters/graphviz/graphviz2png.py"
> +        substituteInPlace asciidoc/resources/filters/graphviz/graphviz2png.py \
> +          --replace-fail '["dot", "-T?"]' '["${lib.getExe' graphviz "dot"}", "-T?"]' \

I'm not sure how this can be called a "fix", but it looks like a smaller and cleaner way to patch the file. (And obviously the sed command didn't fail on missing matches.)
