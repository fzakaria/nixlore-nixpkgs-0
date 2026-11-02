From: "Julia-Roman" <Julia-Roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broadcast-box: 0-unstable-2025-06-04 -> 2.0.2-unstable-2026-06-25
Date: Mon, 02 Nov 2026 01:52:37 +0000
Message-ID: <540165.r5731341960@nixpkgs.nixlore.dev>
In-Reply-To: <540165@nixpkgs.nixlore.dev>
References: <540165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540165#pullrequestreview-5731341960
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update!

**`ExecStart` / `notDefined`:**
```nix
notDefined = opt: serviceCfg ? ${opt} || serviceCfg.${opt} != null;
```
When the attribute is missing, `?` is false, so this falls through to `serviceCfg.${opt}` and throws `attribute 'LogsDirectory' missing`. That happens when `LOGGING_ENABLED = false` or `LOGGING_DIRECTORY` is set, because `LogsDirectory` is then `mkIf false`. Same for `StateDirectory` when `STREAM_PROFILE_PATH` is set. The name is also inverted. I think you want:
```nix
isDefined = opt: serviceCfg ? ${opt} && serviceCfg.${opt} != null;
```

**Nits:**
- The `openFirewall` description reads "…Randomly selected ports will not be opened to open the TCP port in the firewall"; the second half looks like a leftover.
- `HTTPS_REDIRECT_PORT` now defaults to `80` even when `ENABLE_HTTP_REDIRECT` is false. It's harmless since `httpRedirect` requires both, but `null` (as before) would be less surprising.

*Review assisted by Claude Code.*
