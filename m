From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 20:54:32 +0000
Message-ID: <531887.rc3416505788@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412680702@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412680702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3416505788
X-GitHub-Login: debtquity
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

If upstream repository is built as-is, it will bake this env file into the distributable web artifact:

https://github.com/stalwartlabs/webui/blob/main/.env.development#L1

But on second review, `VITE_API_BASE_URL` should default to "" as per:

> ... In production builds (when empty or unset) requests are relative to the current origin.

> Plus VITE_OAUTH_CLIENT should be VITE_OAUTH_CLIENT_ID.

will fix, thanks
