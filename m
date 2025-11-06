From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Thu, 06 Nov 2025 19:08:40 +0000
Message-ID: <455502.rc2500456808@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2500456808
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin $out/dist
> +    sed \
> +      -e 's#require.resolve("corepack/package.json")#"${placeholder "out"}/bin"#' \
> +      dist/lib/corepack.cjs > $out/lib/corepack.cjs

Use `substituteInPlace` in `postPatch` and `install` in `installPhase`.
