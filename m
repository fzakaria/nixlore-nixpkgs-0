From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 11 Nov 2025 19:46:44 +0000
Message-ID: <460313.rc2515514827@nixpkgs.nixlore.dev>
In-Reply-To: <460313.patch.45e0a68ef8b9@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev> <460313.patch.45e0a68ef8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#discussion_r2515514827
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
> @@ -26,7 +25,9 @@ buildNpmPackage rec {
>      ln -s ${playwright-test}/lib/node_modules/playwright-core $out/lib/node_modules/@playwright/mcp/node_modules/playwright-core
>  
>      wrapProgram $out/bin/mcp-server-playwright \
> -      --set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}
> +      --set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers} \
> +      --set PLAYWRIGHT_MCP_BROWSER chromium \
> +      --run "export PLAYWRIGHT_MCP_USER_DATA_DIR=\$(mktemp -d)"

Nice! Can we make it to use user vars when they are defined? Something like this should work:

```suggestion
      --set-default PLAYWRIGHT_MCP_BROWSER chromium \
      --run 'if [ -z "$PLAYWRIGHT_MCP_USER_DATA_DIR" ]; then PLAYWRIGHT_MCP_USER_DATA_DIR="$(mktemp -d -t mcp-pw-XXXXXX)"; export PLAYWRIGHT_MCP_USER_DATA_DIR; trap "rm -rf \"$PLAYWRIGHT_MCP_USER_DATA_DIR\"" EXIT; fi'
```
