From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-mcp: fix readonly profile destination
Date: Mon, 15 Jun 2026 15:14:27 +0000
Message-ID: <525695.rc3414558255@nixpkgs.nixlore.dev>
In-Reply-To: <525695.rc3408620300@nixpkgs.nixlore.dev>
References: <525695@nixpkgs.nixlore.dev> <525695.rc3408620300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525695#discussion_r3414558255
X-GitHub-Login: jaredmontoya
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

Implemented using `PLAYWRIGHT_MCP_ISOLATED=1`.
Tested, seems to work as expected.
