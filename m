From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 15:03:17 +0000
Message-ID: <523847.rc3330407844@nixpkgs.nixlore.dev>
In-Reply-To: <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330407844
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -97,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isDarwin "-fobjc-arc";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fobjc-arc";
```

even better if we can use `CFLAGS`
