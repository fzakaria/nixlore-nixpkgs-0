From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Sat, 25 Apr 2026 10:11:16 +0000
Message-ID: <513033.rc3141804252@nixpkgs.nixlore.dev>
In-Reply-To: <513033.rc3141782757@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.rc3141782757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3141804252
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -730,7 +730,8 @@ let
>              memSize
>              ;
>  
> -          debs = (lib.intersperse "|" debs);
> +          debsFlat = lib.flatten debs;
> +          debsGrouped = debs;

Example from the debian test:
```
# This is a generated file.  Do not modify!
# Following are the Debian packages constituting the closure of: base-passwd dpkg libc6-dev perl bash dash gzip bzip2 tar grep mawk sed findutils g++ make curl patch locales coreutils util-linux file dpkg-dev pkg-config login passwd sysvinit diff

{ fetchurl }:

[

  [

    (fetchurl {
      url = "https://snapshot.debian.org/archive/debian/20260105T082626Z/pool/main/g/gcc-14/gcc-14-base_14.2.0-19_amd64.deb";
      sha256 = "5b6825de4263824b78c4c51f6476414f3b4e89c2ab63e81dc8b9b5501e867cf6";
    })

  ]

  [

    (fetchurl {
      url = "https://snapshot.debian.org/archive/debian/20260105T082626Z/pool/main/g/gcc-14/libgcc-s1_14.2.0-19_amd64.deb";
      sha256 = "3c71917b490d1a17aed43196a2787a256ecf060526cdb20216a74bedc061b150";
    })

    (fetchurl {
      url = "https://snapshot.debian.org/archive/debian/20260105T082626Z/pool/main/g/glibc/libc6_2.41-12_amd64.deb";
      sha256 = "6cff801097cd0eb2126b60e533f37afdc78456efacdf2bfae62877f00c795d0b";
    })

  ]

  <...>
]
```
This is the `expr` part of `debs = import expr { inherit fetchurl; } ++ extraDebs;`
