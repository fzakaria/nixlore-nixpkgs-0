From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] napi-rs-cli_3: init at 3.7.4
Date: Mon, 26 Jan 2026 23:58:56 +0000
Message-ID: <484061.rc2729729696@nixpkgs.nixlore.dev>
In-Reply-To: <484061@nixpkgs.nixlore.dev>
References: <484061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484061#discussion_r2729729696
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/napi-rs-cli/package.nix b/pkgs/by-name/na/napi-rs-cli/package.nix
> @@ -1,30 +1,65 @@
> [...]
> +    cp -r cli/dist "$out/lib/napi-rs-cli"
> +    cp -r node_modules "$out/lib/napi-rs-cli"
> +
> +    # Remove workspace symlinks that point to non-existent paths
> +    find "$out/lib/napi-rs-cli/node_modules" -type l ! -exec test -e {} \; -delete
>  
> -    makeWrapper ${nodejs}/bin/node "$out/bin/napi" --add-flags "$out/lib/napi-rs-cli/index.js"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/napi" \

```suggestion
    makeWrapper ${lib.getExe nodejs} "$out/bin/napi" \
```
