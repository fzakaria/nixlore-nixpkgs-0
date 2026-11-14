From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: prepend target triple to pkg-config calls when cross
Date: Sat, 14 Nov 2026 20:32:54 +0000
Message-ID: <560025.rc4575534140@nixpkgs.nixlore.dev>
In-Reply-To: <560025.patch.c81b22d732dd@nixpkgs.nixlore.dev>
References: <560025@nixpkgs.nixlore.dev> <560025.patch.c81b22d732dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560025#discussion_r4575534140
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
> @@ -70,10 +71,10 @@ skawarePackages.buildPackage {
>        -Wall -Wpedantic \
>        -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
>        -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
> -      $(pkg-config --cflags libskarnet) \
> +      $(${stdenv.cc.targetPrefix}pkg-config --cflags libskarnet) \

```suggestion
      $($PKG_CONFIG) \
```
