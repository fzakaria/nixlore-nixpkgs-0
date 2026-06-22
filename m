From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 07:08:59 +0000
Message-ID: <534075.rc3450364934@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3450364934
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -161,10 +170,13 @@ stdenv.mkDerivation (
> [...]
>        lua.pkgs.libluv
>        neovimLuaEnv
> -      tree-sitter
> +      treeSitterForNeovim
>        unibilium
>        utf8proc
>      ]
> +    ++ lib.optionals wasmSupport [

```suggestion
    ++ lib.optional wasmSupport wasmtime_36
```

The same for other `lib.optionals wasmSupport [ wasmtime_36 ]`
