From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 21:00:08 +0000
Message-ID: <475836.rc2699953735@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2699661001@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2699661001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699953735
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,171 @@ rec {
> [...]
> +              default = false;
> +            };
> +            path = mkOption {
> +              type = nullOr (either path singleLineStr);
> +              description = "The path of the credential data. If given, the credential will be consumed via `LoadCredential[Encrypted]`";
> +              default = null;
> +            };
> +            data = mkOption {

I've reworded to try to align better with the language used for systemd concepts/docs.

~~It's now:~~
- ~~`loadPath` (for **Load**Credential: name:**path**)~~
- ~~`setValue` (for **Set**Credential: name:**value**)~~
- ~~`importName` (for **Import**Credential: **name**:rename)~~

~~But maybe this is a bit wordy? Could also try `load` / `set` / `import`, or `path` / `value` / `rename`~~

I've gone with `path` / `value` / `rename` for now. This aligns with systemd creds docs, and I think it's clear enough if someone is setting `passwordSecret.path` or `passwordSecret.value` what that probably means. Perfectly happy to be pushed in another direction though...
