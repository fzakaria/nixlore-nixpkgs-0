From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecrawl-cli: init at 1.20.0
Date: Mon, 17 Aug 2026 09:26:22 +0000
Message-ID: <550178.rc3795203079@nixpkgs.nixlore.dev>
In-Reply-To: <550178.rc3789712371@nixpkgs.nixlore.dev>
References: <550178@nixpkgs.nixlore.dev> <550178.rc3789712371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550178#discussion_r3795203079
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecrawl-cli/package.nix b/pkgs/by-name/fi/firecrawl-cli/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +    # https://github.com/pnpm/pnpm/issues/3645
> +    find node_modules -xtype l -delete
> +    # - remove non-deterministic files
> +    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
> +    # - copy over node modules
> +    cp -r dist node_modules $out/lib/firecrawl-cli
> +    cp package.json $out/lib/firecrawl-cli

`pnpm deploy` only works in a pnpm workspace which firecrawl-cli doesn't have
