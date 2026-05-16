From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sat, 16 May 2026 02:17:54 +0000
Message-ID: <517473.rc3251840500@nixpkgs.nixlore.dev>
In-Reply-To: <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3251840500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  src = src + "/src-ui";
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit pnpm;
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 3;
> +    hash = "sha256-HO+IDNB3NXWgvV0cvZ5zx46JuXv6Tgroz+YfVump5MA=";

I don't really like that this hash is now in another file but I get why you moved it.
