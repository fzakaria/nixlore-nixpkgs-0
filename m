From: "davidbgonz" <davidbgonz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kiro-cli: New terminal UI tries to install packages using bun
Date: Thu, 04 Jun 2026 15:30:01 +0000
Message-ID: <516857.c4623639252@nixpkgs.nixlore.dev>
In-Reply-To: <516857@nixpkgs.nixlore.dev>
References: <516857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516857#issuecomment-4623639252
X-GitHub-Login: davidbgonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more digging into this. Here's what I found:

The root cause is that `kiro-cli-chat` has bun v1.3.13 **embedded in the binary itself**. At startup, it extracts two files to `~/.local/share/kiro-cli/`:
- `bun` — a dynamically-linked bun binary with hardcoded interpreter `/lib64/ld-linux-x86-64.so.2`
- `tui.js` — the bundled TUI JavaScript application

It then executes `bun tui.js` to render the new terminal UI. There is no `bun install` or `node_modules` — it's a single pre-bundled JS file.

The binary uses sha256 checksums (`bun.sha256`, `tui.js.sha256`) to determine if re-extraction is needed.

### Env vars investigated
- `KIRO_TEST_TUI_JS_PATH` — allows overriding the TUI JS path, but is clearly a test/debug var
- **No env var exists to override the bun binary path** — the binary constructs the path directly to `$XDG_DATA_HOME/kiro-cli/bun`
- The binary does not search `PATH` for bun

### Workarounds
- `--classic` flag uses the legacy UI, bypassing bun entirely (recommended current workaround)
- `--legacy-ui` also works as an alias for the above
- A `buildFHSEnv` wrapper (like `kiro-fhs` / `vscode-fhs`) makes the extracted bun binary work by providing `/lib64/ld-linux-x86-64.so.2` in a bubblewrap namespace

### Path forward
I've filed an upstream issue on kirodotdev/Kiro requesting a `KIRO_BUN_PATH` environment variable to allow overriding the bun binary path. If accepted, we could wrap kiro-cli to point at the nixpkgs `bun` package directly.

In the meantime, a `kiro-cli-fhs` variant (same pattern as `kiro-fhs`) works. Here's an example for anyone who wants to use it in their config now:

```nix
# kiro-cli-fhs.nix
{
  lib,
  buildFHSEnv,
  kiro-cli,
}:

buildFHSEnv {
  pname = "kiro-cli";
  inherit (kiro-cli) version;

  targetPkgs = pkgs: [
    kiro-cli
  ];

  runScript = "kiro-cli";

  meta = kiro-cli.meta // {
    description = "Wrapped variant of kiro-cli which launches in a FHS compatible environment for TUI support";
  };
}
```
