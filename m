From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-mcp: fix readonly profile destination
Date: Tue, 16 Jun 2026 12:21:59 +0000
Message-ID: <525695.rc3420635197@nixpkgs.nixlore.dev>
In-Reply-To: <525695.rc3408620300@nixpkgs.nixlore.dev>
References: <525695@nixpkgs.nixlore.dev> <525695.rc3408620300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525695#discussion_r3420635197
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

I don't think it's worth it to make a wrapper that parses the passed arguments and checks if `--user-data-dir` is among them.
I see the following options:
- `--run 'if [ -z "$PLAYWRIGHT_MCP_USER_DATA_DIR" ]; then export PLAYWRIGHT_MCP_ISOLATED=1; fi'`
- `--set-default PLAYWRIGHT_MCP_ISOLATED = "1"`
- I give up and in order to use the mcp server on NixOS one has to find this (closed) PR where I instruct people who have this problem to just set `PLAYWRIGHT_MCP_ISOLATED = "1";` themselves.
