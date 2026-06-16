From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-mcp: fix readonly profile destination
Date: Tue, 16 Jun 2026 12:37:15 +0000
Message-ID: <525695.rc3420728728@nixpkgs.nixlore.dev>
In-Reply-To: <525695.rc3408620300@nixpkgs.nixlore.dev>
References: <525695@nixpkgs.nixlore.dev> <525695.rc3408620300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525695#discussion_r3420728728
X-GitHub-Login: kalekseev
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

something like that can work

```
        --run '
          has_user_data_dir=
          for arg in "$@"; do
            case "$arg" in
              --user-data-dir|--user-data-dir=*)
                has_user_data_dir=1
                break
                ;;
            esac
          done

          if [ -z "''${PLAYWRIGHT_MCP_ISOLATED-}" ] \
            && [ -z "''${PLAYWRIGHT_MCP_USER_DATA_DIR-}" ] \
            && [ -z "$has_user_data_dir" ]; then
            export PLAYWRIGHT_MCP_ISOLATED=1
          fi
        '
 ```
 
 but I'm happy to have this pr merged as is.
