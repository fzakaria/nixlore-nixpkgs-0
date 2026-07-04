From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwrite-mcp: fix mkdir to nix store #538295
Date: Sat, 04 Jul 2026 18:42:19 +0000
Message-ID: <538297.c4883436469@nixpkgs.nixlore.dev>
In-Reply-To: <538297@nixpkgs.nixlore.dev>
References: <538297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538297#issuecomment-4883436469
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized the code had a small bug so the literal `$HOME` directory was being created. I just changed the code so that now the wrapper looks like this

```
#! /nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash -e
export PLAYWRIGHT_BROWSERS_PATH='/nix/store/2br1n8v0cx3zlqs4bik69d5fm2qm0z3m-playwright-browsers'
export PWMCP_PROFILES_DIR_FOR_TEST="${PWMCP_PROFILES_DIR_FOR_TEST:-${XDG_CACHE_HOME:-$HOME/.cache}/playwright-mcp-profiles}"
export PLAYWRIGHT_MCP_BROWSER=${PLAYWRIGHT_MCP_BROWSER-'chromium'}
exec -a "$0" "/nix/store/hvxi9n3g3xnr3dyqb505yw50i8ihlsx8-playwright-mcp-0.0.76/bin/.playwright-mcp-wrapped"  "$@" 
```

Now it also respects `XDG_CACHE_HOME` if set.
