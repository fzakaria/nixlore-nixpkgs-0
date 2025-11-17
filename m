From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 17 Nov 2025 17:42:05 +0000
Message-ID: <461699.rc2534988286@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2534988286
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
> @@ -1,50 +1,15 @@
> [...]
> -pkgsSpec:
> -
>  let
> -  mods = if lib.isFunction pkgsSpec then pkgsSpec unwrapped.pkgs else pkgsSpec;
> +  mods = if lib.isFunction selector then selector pkgs else selector;
>  in
> +symlinkJoin {
> +  name = unwrapped.pname + "-with-mods" + unwrapped.version;

```suggestion
  name = unwrapped.pname + "-with-mods-" + unwrapped.version;
```
