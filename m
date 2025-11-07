From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 02:46:16 +0000
Message-ID: <455502.rc2501499902@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500457896@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500457896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2501499902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin $out/dist
> +    sed \
> +      -e 's#require.resolve("corepack/package.json")#"${placeholder "out"}/bin"#' \
> +      dist/lib/corepack.cjs > $out/lib/corepack.cjs
> +    node -p 'Object.keys(require("./package.json").publishConfig.bin).join("\0")' | while IFS= read -r -d "" binName; do

Even if you set dontNpmPrune?
EDIT: yes, I assume it will be the same
