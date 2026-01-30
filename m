From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: enable `--no-upgrade-check` by default
Date: Fri, 30 Jan 2026 20:39:10 +0000
Message-ID: <485462.c3825640678@nixpkgs.nixlore.dev>
In-Reply-To: <485462@nixpkgs.nixlore.dev>
References: <485462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485462#issuecomment-3825640678
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it works...
```
❯ ./result/bin/fresh --help
A terminal text editor with multi-cursor support

Usage: fresh [OPTIONS] [FILES]...

Arguments:
  [FILES]...  Files to open. Supports line:col syntax (e.g., file.txt:10:5), remote paths (user@host:path), and "-" for stdin

Options:
      --stdin                       Read content from stdin (alternative to using "-" as filename)
      --no-plugins                  Disable plugin loading
      --config <PATH>               Path to configuration file
      --log-file <PATH>             Path to log file for editor diagnostics (default: system temp dir)
      --event-log <LOG_FILE>        Enable event logging to the specified file
      --no-session                  Don't restore previous session (start fresh)
      --no-upgrade-check            Disable upgrade checking and anonymous telemetry
      --dump-config                 Print the effective configuration as JSON and exit
      --show-paths                  Print the directories used by Fresh and exit
      --locale <LOCALE>             Override the locale (e.g., 'en', 'ja', 'zh-CN')
      --check-plugin <PLUGIN_PATH>  Check a plugin by bundling it and printing the output (for debugging)
      --init [<TYPE>]               Initialize a new package (plugin, theme, or language pack)
  -h, --help                        Print help
  -V, --version                     Print version


❯ ./result/bin/fresh --no-upgrade-check
error: the argument '--no-upgrade-check' cannot be used multiple times

Usage: fresh [OPTIONS] [FILES]...

For more information, try '--help'.
```
