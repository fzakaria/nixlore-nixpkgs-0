From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 20:40:39 +0000
Message-ID: <590035.rc4620480732@nixpkgs.nixlore.dev>
In-Reply-To: <590035.rc4620103052@nixpkgs.nixlore.dev>
References: <590035@nixpkgs.nixlore.dev> <590035.rc4620103052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590035#discussion_r4620480732
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    preConfigure = ''
> -    makeFlagsArray+=(

Actually, I think the docs should be updated: without/before `__structuredAttrs` `makeFlags` will be passed to the builder as a string value, so we need the alternative `makeFlagsArray` on the bash side to append to. But when `__structuredAttrs` are enabled (as has been done by @ethancedwards8 for this package recently) `makeFlags` will also be an array on the bash side so we can append to this directly. Eventually `...FlagsArray`s should go away entirely in nixpkgs.

In this case we could actually move it to the nix side completely...

```
makeFlags = [
  "PREFIX=${placeholder "out"}"
  "CC=${stdenv.cc.targetPrefix}cc"
];
```
