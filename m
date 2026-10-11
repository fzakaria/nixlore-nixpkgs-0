From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 11 Oct 2026 02:56:34 +0000
Message-ID: <572638.rc4240043962@nixpkgs.nixlore.dev>
In-Reply-To: <572638.patch.c5efe1ac56b3@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev> <572638.patch.c5efe1ac56b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#discussion_r4240043962
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -131,39 +139,56 @@ let
> [...]
> +  wasiCC = pkgsCross.wasi32.stdenv.cc;
> +  wasiSdk = symlinkJoin {
> +    name = "wasi-sdk";
> +    paths = [ wasiCC ];
> +    postBuild = ''
> +      ln -s ${wasiCC.targetPrefix}clang $out/bin/clang
> +    '';
> +  };

Seeing as this relates to `TREE_SITTER_WASI_SDK_PATH`... does this fix the issue #521961 was attempting to solve?
