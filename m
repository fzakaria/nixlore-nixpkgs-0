From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ast-grep-py: init at 0.39.1
Date: Fri, 01 Aug 2025 15:30:40 +0000
Message-ID: <429708.rc2248271463@nixpkgs.nixlore.dev>
In-Reply-To: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev> <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708#discussion_r2248271463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    nativeBuildInputs = with rustPlatform; [
> +      cargoSetupHook
> +      maturinBuildHook
> +    ];
> +
> +    prePatch = ''
> +      substituteInPlace ./crates/pyo3/tests/test_register_lang.py \
> +        --replace-fail '../..' ${finalAttrs.src}

Could you just replace with `ast-grep.src` and reverse the upside-down expression? It just feels a bit of unnecessary. `finalAttrs` here isn't what people usually mean too
