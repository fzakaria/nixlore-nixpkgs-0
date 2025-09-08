From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Mon, 08 Sep 2025 12:12:42 +0000
Message-ID: <441173.rc2330055991@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2330055991
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -22,25 +24,154 @@ lib.makeScope newScope (
> [...]
> +                    local crate="$1" ver="$2"
> +
> +                    find "$root_dir" -name Cargo.toml -print0 |
> +                    while IFS= read -r -d ''' toml; do
> +                      sed -i -E "s|^([[:space:]]*$crate[[:space:]]*=[[:space:]]*\")[^\"]*(\".*)|\1$ver\2|" "$toml" || true
> +                      sed -i -E "s|^([[:space:]]*$crate[[:space:]]*=[[:space:]]*\{[^}]*version[[:space:]]*=[[:space:]]*\")[^\"]*(\"[^}]*\})|\1$ver\2|" "$toml" || true
> +                    done
> +                  }

You should probably use [`cargo-edit`](https://github.com/killercup/cargo-edit/) for this, something like:

```ShellSession
$ cargo upgrade -p "$pkg@$ver"
```
