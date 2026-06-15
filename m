From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:16:37 +0000
Message-ID: <531887.rc3412680702@nixpkgs.nixlore.dev>
In-Reply-To: <531887.r4496302154@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.r4496302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412680702
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/webui.nix b/pkgs/by-name/st/stalwart/webui.nix
> @@ -0,0 +1,81 @@
> [...]
> +  nix-update-script,
> +  writeText,
> +  prod ? true,
> +  env ? {
> +    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
> +    # https://github.com/stalwartlabs/webui/blob/main/.env.development
> +    VITE_API_BASE_URL = "http://localhost:8080";
> +    VITE_OAUTH_CLIENT = "stalwart-webui";

Why is this necessary? The readme indicates that reasonable defaults are used if these variables aren't present, and we don't need a development environment.

Plus `VITE_OAUTH_CLIENT` should be `VITE_OAUTH_CLIENT_ID`.
