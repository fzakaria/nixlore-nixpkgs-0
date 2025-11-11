From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Tue, 11 Nov 2025 12:18:31 +0000
Message-ID: <456672.rc2514026321@nixpkgs.nixlore.dev>
In-Reply-To: <456672.patch.eb15c88da1c7@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev> <456672.patch.eb15c88da1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#discussion_r2514026321
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bencher-console/package.nix b/pkgs/by-name/be/bencher-console/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    cd services/console
> +
> +    substituteInPlace astro.config.mjs \
> +      --replace-fail '// import node from "@astrojs/node";' 'import node from "@astrojs/node";' \
> +      --replace-fail 'adapter: undefined' 'adapter: node({mode: "standalone"})'
> +
> +    wasm-pack build ../../lib/bencher_valid --target web --release --no-default-features --features wasm

```suggestion
    wasm-pack build ../../lib/bencher_valid --target web --release --no-default-features --features wasm,plus
```

If I add ",plus" here, the build succeeds, but the package becomes unfree.
