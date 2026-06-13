From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-mcp: fix readonly profile destination
Date: Sat, 13 Jun 2026 21:17:16 +0000
Message-ID: <525695.rc3408620300@nixpkgs.nixlore.dev>
In-Reply-To: <525695.patch.e18cf3abea0e@nixpkgs.nixlore.dev>
References: <525695@nixpkgs.nixlore.dev> <525695.patch.e18cf3abea0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525695#discussion_r3408620300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
> @@ -38,7 +38,8 @@ buildNpmPackage rec {
>  
>      wrapProgram $out/bin/playwright-mcp \
>        --set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers} \
> -      --set-default PLAYWRIGHT_MCP_BROWSER chromium
> +      --set-default PLAYWRIGHT_MCP_BROWSER chromium \
> +      --run 'if [ -z "$PLAYWRIGHT_MCP_USER_DATA_DIR" ]; then PLAYWRIGHT_MCP_USER_DATA_DIR="$(mktemp -d -t mcp-pw-XXXXXX)"; export PLAYWRIGHT_MCP_USER_DATA_DIR; trap "rm -rf \"$PLAYWRIGHT_MCP_USER_DATA_DIR\"" EXIT; fi'

Is it useful to keep this after shutdown? maybe we should instead use XDG_CACHE_DIR?
