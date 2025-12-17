From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: Allow namespace configuration of packages, propogate more overrides, simplify env building
Date: Wed, 17 Dec 2025 20:56:50 +0000
Message-ID: <471798.rc2628617014@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798#discussion_r2628617014
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -5,30 +5,27 @@
> [...]
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/typst" \
> +      --set TYPST_PACKAGE_CACHE_PATH $TYPST_LIB_DIR
> +  '';
> +
> +  meta = builtins.removeAttrs typst [ "position" ];

I think this is what's intended?
```suggestion
  meta = builtins.removeAttrs typst.meta [ "position" ];
```
