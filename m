From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 11 Nov 2025 19:30:08 +0000
Message-ID: <460313.c3518453657@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3518453657
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some trial and error I managed to get the MCP thing to work out of the box.

- `PLAYWRIGHT_MCP_BROWSER` should be set to chromium, as chrome isn't included by default in `playwright-browsers` - users can override by specifying `--browser` to the CLI.
- `PLAYWRIGHT_MCP_USER_DATA_DIR` is set to a tmp dir. Users can override by passing `--user-data-dir` explicitly to the CLI. I had to use `wrapProgram --run` to avoid escaping the value of the environment variable, but it seems to work and the wrapped bash script looks fine to me:

```bash
#! /nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash -e
export PLAYWRIGHT_BROWSERS_PATH='/nix/store/n8sls011ndls6as2rbsp2s22aba0hc8r-playwright-browsers'
export PLAYWRIGHT_MCP_BROWSER='chromium'
export PLAYWRIGHT_MCP_OUTPUT_DIR=$(mktemp -d)
exec -a "$0" "/nix/store/lqz38qlq83b8780lqizhxid7i0ynrms2-playwright-mcp-0.0.35/bin/.mcp-server-playwright-wrapped"  "$@" 
```

The environment variables used are defined here:
https://github.com/microsoft/playwright-mcp/blob/22043cb3ef0510827fa1480f78db39cd5be3f2f1/src/config.ts#L202-L226

This might become redundant at some point in the future, as [`playwright-mcp`is supposed to support `$XDG_CACHE_HOME`](https://github.com/microsoft/playwright-mcp/tree/8cc557d677f4a1196d12e1c479857dd39796226c?tab=readme-ov-file#user-profile), but the documentation seems to be out of sync for v0.0.35; there's [code to compute the cacheDir](https://github.com/microsoft/playwright-mcp/blob/22043cb3ef0510827fa1480f78db39cd5be3f2f1/src/utils/fileUtils.ts) but it [doesn't seem to be used in v0.0.35](https://github.com/microsoft/playwright-mcp/blob/22043cb3ef0510827fa1480f78db39cd5be3f2f1/src/config.ts#L21).
