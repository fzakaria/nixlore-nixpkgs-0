From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: Fixes code generation to use generic arch, not native
Date: Sat, 21 Feb 2026 03:19:25 +0000
Message-ID: <491562.rc2835763443@nixpkgs.nixlore.dev>
In-Reply-To: <491562.patch.c0de9821ef1a@nixpkgs.nixlore.dev>
References: <491562@nixpkgs.nixlore.dev> <491562.patch.c0de9821ef1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491562#discussion_r2835763443
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -99,6 +99,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # case.
> +  env.arch =
> +    if stdenv.hostPlatform.isx86_64 then
> +      "x86-64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "armv8-a"
> +    else
> +      "native";

Do we want to eval warn here?

```
lib.warn ''
  architecture '${stdenv.hostPlatform.system}' compiles with native optimizations, 
  this may result in crashes on incompatible CPUs!
'' "native";
```
