From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 11:05:53 +0000
Message-ID: <531887.rc3442023376@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3441060118@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3441060118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3442023376
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +  writeText,
> +  prod ? true,
> +  env ? {
> +    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
> +    # https://github.com/stalwartlabs/webui/blob/main/.env.development
> +    VITE_API_BASE_URL = "";
> +    VITE_OAUTH_CLIENT_ID = "stalwart-webui";
> +  },

NODE_ENV=production is a default during build, is says it in the doc you linked.
mode is what loads different .env.[mode] file and NODE_ENV is a legacy convention that packages like express used to add additional assertion checks and stuff based on it during the development. NODE_ENV sets import.meta.env.DEV in Vite which is used like this afterwards: https://github.com/search?q=repo%3Astalwartlabs%2Fwebui+import.meta.env.dev&type=code

So just keeping this empty with links to the docs is ok, those who want to debug webui can copy-paste stuff from .env.development and then add NODE_ENV=development additionally.
Maybe stalwart should actually add NODE_ENV in their .env.development file too so it is clearer.
