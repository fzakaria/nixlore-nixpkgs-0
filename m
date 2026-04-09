From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ogre-next: add darwin support
Date: Thu, 09 Apr 2026 16:55:58 +0000
Message-ID: <501202.rc3059411144@nixpkgs.nixlore.dev>
In-Reply-To: <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev> <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202#discussion_r3059411144
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
> @@ -41,6 +43,35 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

We should avoid conditional patches when they don't break other platforms.
```suggestion
  postPatch = ''
```
