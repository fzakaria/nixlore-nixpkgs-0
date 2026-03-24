From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 03:52:08 +0000
Message-ID: <490230.rc2978831922@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r2978831922
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/playwright-cli \
> +      --set-default PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}
> +  '';

The bundled `playwright-core` (1.59.0-alpha) doesn't match the `playwright-driver.browsers` version (1.57.0). This version mismatch between the library and browser binaries can cause compatibility issues at runtime.
Similar to how `playwright-mcp` handles this, the npm-bundled playwright and playwright-core should be replaced with symlinks to `playwright-test` from nixpkgs to keep them in sync with `playwright-driver.browsers`.
