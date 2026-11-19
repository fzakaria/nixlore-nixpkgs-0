From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: do not use makeFlagsArray
Date: Thu, 19 Nov 2026 19:39:39 +0000
Message-ID: <590035.rc4634083796@nixpkgs.nixlore.dev>
In-Reply-To: <590035.patch.c20c7f9e5048@nixpkgs.nixlore.dev>
References: <590035@nixpkgs.nixlore.dev> <590035.patch.c20c7f9e5048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590035#discussion_r4634083796
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
> @@ -51,12 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    makeFlagsArray+=(
> -      PREFIX="$out"
> -      CC="$CC"
> -    )
> -  '';
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "CC=${stdenv.cc.targetPrefix}cc"

```suggestion
    "CC:=$(CC)"
```
