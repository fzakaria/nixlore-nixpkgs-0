From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 20:34:32 +0000
Message-ID: <475836.rc2699889525@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2699680292@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2699680292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699889525
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,171 @@ rec {
> [...]
> +            serviceConfig =
> +              {
> +                bindPath ? null,
> +                asserted ? false,
> +                conditional ? false,
> +              }:
> +              {
> +                BindPaths = optionals (bindPath != null) [ "%d/${cred.name}:${bindPath}" ];

I think the two are equivalent here. When systemd binds credentials to `%d` / `$CREDENTIALS_PATH` this is already a read-only mount IIUC, so BindPath will also produce a readonly mount. But sure, it doesn't hurt to make that explicit, will do.
