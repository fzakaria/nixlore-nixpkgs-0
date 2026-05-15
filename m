From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Fri, 15 May 2026 09:36:47 +0000
Message-ID: <520197.c4458677969@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4458677969
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built this, but when trying to run it, I got errors:
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-520197]$ ./results/ringboard-x86_64-linux/bin/ringboard-egui
> 
> thread '<unnamed>' (514321) panicked at library/core/src/io/borrowed_buf.rs:277:9:
> assertion failed: n <= self.buf.init - self.buf.filled
> stack backtrace:
> note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
> Aborted                    (core dumped) ./results/ringboard-x86_64-linux/bin/ringboard-egui
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-520197]$ ./results/ringboard-x86_64-linux/bin/ringboard-
> ringboard-egui*   ringboard-server* ringboard-tui*    ringboard-x11*
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-520197]$ ./results/ringboard-x86_64-linux/bin/ringboard-tui
> 
> thread '<unnamed>' (514636) panicked at library/core/src/io/borrowed_buf.rs:277:9:
> assertion failed: n <= self.buf.init - self.buf.filled
> stack backtrace:
> note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
> Aborted                    (core dumped) ./results/ringboard-x86_64-linux/bin/ringboard-tui
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-520197]$ ./results/ringboard-x86_64-linux/bin/ringboard-x11
> Error: Config deserialization failed
> │
> ╰─▶ TOML parse error at line 1, column 11
>       |
>     1 | version = "V1"
>       |           ^^^^
>     unknown variant `V1`, expected `1`
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-520197]$ ./results/ringboard-x86_64-linux/bin/ringboard
> The Ringboard (clipboard history) CLI
> 
> Usage: ringboard <COMMAND>
> 
> Commands:
>   get              Get an entry from the database
>   last             Get an entry from the database by position (rather than by ID in [get])
>   search           Searches the Ringboard database for entries matching a query
>   add              Add an entry to the database
>   favorite         Favorite an entry
>   unfavorite       Unfavorite an entry
>   move-to-front    Move an entry to the front, making it the most recent entry
>   swap             Swap the positions of two entries
>   remove           Delete an entry from the database
>   wipe             Wipe the entire database
>   import           Migrate from other clipboard managers to Ringboard
>   garbage-collect  Run garbage collection on the database
>   configure        Modify app settings
>   debug            Debugging tools for developers
>   help             Print this message or the help of the given subcommand(s)
> 
> Options:
>   -h, --help     Print help (use `--help` for more detail)
>   -V, --version  Print version
> ```
>
> Is that because I didn't stop the old ringboard yet and I didn't upgrade the config yet?
> If so, how would I go about doing those?

That might be the config change mentioned here: https://github.com/SUPERCILEX/clipboard-history/releases/tag/0.15.0
