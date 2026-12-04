From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: 26.1120.50957 -> 26.1123.101703
Date: Fri, 04 Dec 2026 03:11:54 +0000
Message-ID: <597306.c7399796553@nixpkgs.nixlore.dev>
In-Reply-To: <597306@nixpkgs.nixlore.dev>
References: <597306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597306#issuecomment-7399796553
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where were you seeing the need to have the XDG_CACHE_HOME change?

When launching `chatgpt` with `XDG_CACHE_HOME` set to something other than `$HOME/.cache`, the app fails to sync the bundled primary-runtime plugins at startup and logs this error every 30 seconds in `~/.local/state/codex/logs/.../codex-desktop-*.log`:

```text
[BundledPluginsMarketplace] bundled_plugins_marketplace_add_failed errorMessage="marketplace `openai-primary-runtime` is reserved and cannot be added from this source"
[primary-runtime-host] primary_runtime_restore_failed errorMessage="Failed to sync primary runtime bundled plugin marketplace"
```

This happens because the electron bundle hardcodes the plugin cache root to `homedir()/.cache/codex-runtimes/codex-primary-runtime/plugins`, whereas `codex` (in `codex-rs/core-plugins/src/marketplace_policy.rs`, `primary_runtime_cache_dir()`) uses `dirs::cache_dir()`, which respects `XDG_CACHE_HOME` on Linux. When the two paths diverge, `codex` does not recognize the directory as the managed `openai-primary-runtime` path and rejects `plugin/marketplace/add` for the reserved marketplace name, preventing the 5 bundled plugins (`documents`, `pdf`, `spreadsheets`, `presentations`, `template-creator`) from installing.

I used gpt-6.2-sol to do this research, btw.
