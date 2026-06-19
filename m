From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 12:21:56 +0000
Message-ID: <531887.rc3442440953@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3442042171@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3442042171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3442440953
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-XusIkv2lSwO/FXy+QsLAtcrSwN28SUa07/kj39Mr+u0=";
> +  __structuredAttrs = true;
> +  nativeBuildInputs = [ gnutar ];
> +
> +  preBuild = ''
> +    rm .env.development

> That's what the prod toggle is there for

I mean, `npm run build` runs `vite build`, and as you see `--mode` flag isn't passed, so the vite mode is always production, and as such `.env.development` shouldn't be loaded. And `NODE_ENV` is unrelated.
Though I don't know if it is relevant for tests.
