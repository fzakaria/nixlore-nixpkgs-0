From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openonload: Fix build -Wno-error=unused-but-set-variable
Date: Sat, 21 Nov 2026 22:22:12 +0000
Message-ID: <588197.rc4655297154@nixpkgs.nixlore.dev>
In-Reply-To: <588197.patch.0fbd5c1b1151@nixpkgs.nixlore.dev>
References: <588197@nixpkgs.nixlore.dev> <588197.patch.0fbd5c1b1151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588197#discussion_r4655297154
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
> @@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    checkPhase = ''
>      runHook preCheck
> +    export NIX_CFLAGS_COMPILE+=" -Wno-error=unused-but-set-variable"

I'd suggest to actually set this as `env.NIX_CFLAGS_COMPILE` which most of the other packages do in nixpkgs as well (when searching for `NIX_CFLAGS_COMPILE`)

```
  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
```
or similar
