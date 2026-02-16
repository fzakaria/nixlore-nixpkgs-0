From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Mon, 16 Feb 2026 22:38:23 +0000
Message-ID: <475836.rc2814264534@nixpkgs.nixlore.dev>
In-Reply-To: <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2814264534
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -131,16 +137,34 @@ in
> [...]
> -        # Note that a key encrypted by systemd-creds is not a path but a str.
> -        type = with lib.types; either path str;
> +      privateKey = lib.mkOption {
> +        type = with lib.types; nullOr (either path str);
> +        default = null;
>          description = ''
> -          Absolute file path to an SSH private key,
> +          An SSH private key (as an absolute file path or Systemd credential name),

As described here the option can be given as an absolute path.

`types.path.check` essentially seems to check for a leading `/`... This is after the same mechanism used by the publicKey option. It's a bit awkward, but should probably work; a leading slash is (probably? hopefully?) not valid for a cred name since it's used as the file name.

Given that the private key is not necessarily given as a file I renamed the option `privateKey`. Could also have separate `privateKeyFile`/`privateKeyCred` options, or just a `privateKeyCred` option and remove LoadCredential/file support entirely.
