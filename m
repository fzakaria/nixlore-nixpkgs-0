From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 05:08:02 +0000
Message-ID: <475836.rc2679236852@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2658861863@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2658861863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679236852
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -253,4 +256,61 @@ in
> [...]
> +          };
> +        in
> +        {
> +          LoadCredential = optionalStr;
> +          LoadCredentialEncrypted = optionalStr;
> +          SetCredential = optionalStr;
> +          SetCredentialEncrypted = optionalStr;
> +          ImportCredential = optionalStr;

[In NGIpkgs](https://github.com/ju1m/ngipkgs/blob/a74af06f5ef2d71e2c8b4141202f498a3f999b8f/lib/nixos/systemd.nix), I went with only `name`, `path` and `encrypted` for the `submodule` case.
Your proposal is more complete, but I think we can mix the two by leveraging options to do a better job to assist users,
than reusing systemd syntax with `:`, eg in pseudo code:
```
LoadCredential = {name :: nullOr str, path::path}
LoadCredentialEncrypted = {name :: nullOr str, path::path}
SetCredential = {name :: nullOr str, string :: str}
SetCredentialEncrypted = {name :: nullOr str, string :: str}
ImportCredential = {name :: str}
```
WDYT?
