From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Tue, 24 Feb 2026 15:07:37 +0000
Message-ID: <489889.rc2847730438@nixpkgs.nixlore.dev>
In-Reply-To: <489889.rc2803482381@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev> <489889.rc2803482381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#discussion_r2847730438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -6,9 +6,14 @@
> [...]
> +{
> +  config,
> +  lib,
> +  ...
> +}@args:
>  
>  let
> +  docPrefix = args.docPrefix or "";

You can't do `. or` or `?` on module arguments directly, because they're generated from the individual module's `functionArgs`. (otherwise a `{ ... }:` function is by definition strict, ie not lazy like it needs to be)
This should work though:

```suggestion
  docPrefix = config._module.args.docPrefix or "";
```
