From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuigreet: Session list empty since update to 0.11.0
Date: Mon, 17 Aug 2026 18:41:34 +0000
Message-ID: <553601.c5318734542@nixpkgs.nixlore.dev>
In-Reply-To: <553601@nixpkgs.nixlore.dev>
References: <553601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553601#issuecomment-5318734542
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@libewa I can confirm the behavior.

`tuigreet` 0.9.1 iterates over `$XDG_DATA_DIRS`, searching for `/wayland-sessions` and `/xsessions` subdirectories under each entry. NixOS adds the directory mentioned in my previous comment to that variable, so `tuigreet` discovers available sessions on its own.

`tuigreet` 0.11.0 still contains that code[^1], but ends up only searching `/usr/share/` because that's what the config now picks as default for `sessions_dirs` and `xsessions_dirs`[^2]. (The call is shadowed by `is_empty`[^3].)

Worth reporting [upstream](https://github.com/tuigreet/tuigreet/issues).

[^1]: https://github.com/tuigreet/tuigreet/blob/0.11.0/crates/tuigreet/src/info.rs#L39-L53
[^2]: https://github.com/tuigreet/tuigreet/blob/0.11.0/crates/tuigreet-config/src/schema.rs#L630-L636
[^3]: https://github.com/tuigreet/tuigreet/blob/0.11.0/crates/tuigreet/src/info.rs#L290-L292
