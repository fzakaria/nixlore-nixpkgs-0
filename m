From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 20:41:47 +0000
Message-ID: <475836.rc2699911819@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2699664951@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2699664951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699911819
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,171 @@ rec {
> [...]
> +              default = null;
> +            };
> +            data = mkOption {
> +              type = nullOr str;
> +              description = "The credential data. If given, the credential will be consumed via `SetCredential[Encrypted]`";
> +              default = null;
> +            };
> +            reference = mkOption {

This should be enforced at https://github.com/NixOS/nixpkgs/pull/475836/files#diff-493af7699d61f190304789b5333c7aac97bf73c7d1a4f9cdfa01cc06d50cb953R1097:~:text=throw%20%22Credential%20must%20be%20given%20at%20most%20one%20data%2C%20path%2C%20or%20reference

Is there a more direct way to encode that options are mutually exclusive?

(The `reference` option also doesn't make sense to be used alongside the `encrypted` option and I've not bothered to enforce that, so shout if you think it's worth doing so.)
