From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: fix evaluation on non-Linux platforms
Date: Sat, 05 Dec 2026 01:17:07 +0000
Message-ID: <597744.rc4808087607@nixpkgs.nixlore.dev>
In-Reply-To: <597744.patch.765b4bb73e45@nixpkgs.nixlore.dev>
References: <597744@nixpkgs.nixlore.dev> <597744.patch.765b4bb73e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597744#discussion_r4808087607
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -59,11 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    libseccomp
>      gdbm
> -    groff
> +    groff # (Yes, 'groff' is both native and build input)
>      libiconv'
> -  ]; # (Yes, 'groff' is both native and build input)
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux libseccomp;

```suggestion
  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libseccomp) libseccomp;
```
a bit uglier, but perhaps this? libseccomp has a ton of `badPlatforms` too. mostly niche stuff, though, so not suuuper consequential.
