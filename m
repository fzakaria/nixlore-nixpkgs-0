From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Mon, 02 Feb 2026 00:04:56 +0000
Message-ID: <485134.rc2752148437@nixpkgs.nixlore.dev>
In-Reply-To: <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2752148437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
> +  env.npm_config_nodedir = nodejs;
> +
> +  postPatch = ''
> +    substituteInPlace apps/papra-server/src/modules/app/static-assets/static-assets.routes.ts \
> +      --replace-fail "./public" "$out/lib/public"
> +    substituteInPlace apps/papra-server/src/modules/app/static-assets/static-assets.routes.ts \

```suggestion
      --replace-fail "./public" "$out/lib/public" \
```
