From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 14 Nov 2025 17:23:52 +0000
Message-ID: <455502.rc2528327393@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500460266@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500460266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2528327393
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  nodejs = nodejs;
> +  nativeBuildInputs = [
> +    finalAttrs.nodejs
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
> +  ];
> +  buildInputs = [
> +    finalAttrs.nodejs

With `nodejs` in the `buildInputs`:

```console
$ head -1 result/bin/corepack
#!/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node
```

Without `nodejs` in `buildInputs`:

```console
$ head -1 result/bin/corepack
#!/usr/bin/env node
```

Except in the shabang, the executable does not reference any binary
