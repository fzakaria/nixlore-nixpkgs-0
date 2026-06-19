From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 07:53:21 +0000
Message-ID: <531887.rc3441060118@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.6e4955524a61@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.6e4955524a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3441060118
X-GitHub-Login: lunagl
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

So the [documentation](https://vite.dev/guide/env-and-mode#node-env-and-modes) is frankly confusing as hell (NODE_ENV doesn't change the mode, but it also effectively does??).

In any case I don't think we currently do anything to actually set the mode or whatever to the value indicated by `prod`. If we assume that setting `NODE_ENV` is fine and does what we want, I'd suggest the following: 
```suggestion
  env ? {
    # https://vite.dev/guide/env-and-mode#node-env-and-modes
    NODE_ENV = "production";
    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
    # https://github.com/stalwartlabs/webui/blob/main/.env.development
  },
```
I also removed the other two vars as those were equivalent to their default values.
