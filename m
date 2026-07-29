From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Wed, 29 Jul 2026 13:34:46 +0000
Message-ID: <490230.rc3674746542@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r3674746542
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  npmDepsHash = "sha256-4x3ozVrST6LtLoHl9KtmaOKrkYwCK84fwEREaoNaESc=";
> +
> +  dontNpmBuild = true;
> +
> +  # playwright-cli imports playwright/lib/cli/client/program, which current
> +  # nixpkgs playwright-test does not export, so keep the vendored Playwright
> +  # until nixpkgs Playwright is updated to a compatible version.

Please update to v0.1.14 and use `playwright-test` from nixpkgs. It should be fully compatible.

https://github.com/microsoft/playwright-cli/blob/9b118a1a737662fa118d591b5687340b86005d5c/package.json#L25-L26
