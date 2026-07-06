From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-mcp: tries to write to nix store
Date: Mon, 06 Jul 2026 15:53:36 +0000
Message-ID: <538295.c4894845369@nixpkgs.nixlore.dev>
In-Reply-To: <538295@nixpkgs.nixlore.dev>
References: <538295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538295#issuecomment-4894845369
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a pull request https://github.com/NixOS/nixpkgs/pull/538297 which I just closed in favor of whatever this other PR does https://github.com/NixOS/nixpkgs/pull/525695. For now I can just fix this setting explicitly the `--user-data-dir`

```
claude mcp remove playwright-mcp
claude mcp add --scope user --transport stdio playwright-mcp -- playwright-mcp --headless --user-data-dir $(echo $HOME/.cache/playwright-mcp-profiles)
```

I won't close the issue as I consider the MCP should work out of the box
