From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.pkgsMusl.gcc: Use libssp_nonshared from musl
Date: Wed, 04 Mar 2026 17:02:28 +0000
Message-ID: <496518.rc2884979922@nixpkgs.nixlore.dev>
In-Reply-To: <496518.rc2884929309@nixpkgs.nixlore.dev>
References: <496518@nixpkgs.nixlore.dev> <496518.rc2884929309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496518#discussion_r2884979922
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -252,3 +252,4 @@ optionals noSysDirs (
>      hash = "sha256-8I2G4430gkYoWgUued4unqhk8ZCajHf1dcivAeuLZ0E=";
>    })
>  ]
> +++ optional (targetPlatform.isMusl && targetPlatform.isx86_32) ./libssp-noshared-musl32.patch

I did so for rebuild avoidance. The underlying issue is also [specific to 32-bit x86](https://www.openwall.com/lists/musl/2018/09/11/2). From that link, it seems the issue might also apply to PowerPC, so that might actually be worth adding.
