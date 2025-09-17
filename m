From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-mcp: Does not work
Date: Wed, 17 Sep 2025 11:05:25 +0000
Message-ID: <443704.c3302474882@nixpkgs.nixlore.dev>
In-Reply-To: <443704@nixpkgs.nixlore.dev>
References: <443704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443704#issuecomment-3302474882
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp  it was broken in https://github.com/NixOS/nixpkgs/pull/429913 and newer versions of mcp need to be build from  playwright monorepo so need changes to deriviation.

For now workaround that we use:

```
pkgs.writeShellScriptBin "mcp-server-playwright" ''
            export PWMCP_PROFILES_DIR_FOR_TEST="$PWD/.pwmcp-profiles"
            exec ${pkgs.playwright-mcp}/bin/mcp-server-playwright "$@"
          ''
```
