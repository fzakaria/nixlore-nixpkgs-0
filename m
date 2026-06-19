From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 19:25:06 +0000
Message-ID: <531887.rc3444258067@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3441060118@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3441060118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3444258067
X-GitHub-Login: debtquity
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

I removed this entirely and it's much more simple. Now it's configurable via `env` attr. Override as necessary in upstream nixos module.
