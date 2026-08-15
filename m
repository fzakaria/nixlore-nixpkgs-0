From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecrawl-mcp: init at 3.24.0
Date: Sat, 15 Aug 2026 16:02:46 +0000
Message-ID: <529443.rc3789716466@nixpkgs.nixlore.dev>
In-Reply-To: <529443.patch.336b5b489ab4@nixpkgs.nixlore.dev>
References: <529443@nixpkgs.nixlore.dev> <529443.patch.336b5b489ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529443#discussion_r3789716466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +    # https://github.com/pnpm/pnpm/issues/3645
> +    find node_modules -xtype l -delete
> +    # - remove non-deterministic files
> +    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
> +    # - copy over node modules
> +    cp -r dist node_modules $out/lib/firecrawl-mcp
> +    cp package.json $out/lib/firecrawl-mcp

Why not use pnpm deploy?
