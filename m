From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:55:29 +0000
Message-ID: <573013.rc4319273786@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319273786
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-server/package.nix b/pkgs/by-name/af/affine-server/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +    if stdenv.hostPlatform.isx86_64 then
> +      "amd64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "arm64"
> +    else if stdenv.hostPlatform.isArm then
> +      "armv7"
> +    else
> +      throw "Unsupported architecture";


```suggestion
  targetArch = if stdenv.hostPlatform.isx86_64 then "amd64" else "arm64";
```

if you set `meta.platforms` to limit this to x86_64 and aarch64, the `armv7` and `throw` branches can't be reached
