From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Sat, 25 Oct 2025 13:57:38 +0000
Message-ID: <455502.rc2462820627@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2462820627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/lib $out/bin
> +    sed \
> +      -e 's#require.resolve("corepack/package.json")#"${placeholder "out"}"#' \
> +      dist/lib/corepack.cjs > $out/lib/corepack.cjs
> +    node -p 'Object.keys(require("./package.json").publishConfig.bin).join("\n")' | while read -r binName; do
> +      echo "Preparing bin/$binName"
> +      sed \
> +        -e 's#/usr/bin/env node#${lib.getExe nodejs}#'\

```suggestion
```
Isn't that done automatically if you add nodejs to buildInputs?
