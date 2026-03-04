From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.pkgsMusl.gcc: Use libssp_nonshared from musl
Date: Wed, 04 Mar 2026 16:53:33 +0000
Message-ID: <496518.rc2884929309@nixpkgs.nixlore.dev>
In-Reply-To: <496518.patch.82c6fd534444@nixpkgs.nixlore.dev>
References: <496518@nixpkgs.nixlore.dev> <496518.patch.82c6fd534444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496518#discussion_r2884929309
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -252,3 +252,4 @@ optionals noSysDirs (
>      hash = "sha256-8I2G4430gkYoWgUued4unqhk8ZCajHf1dcivAeuLZ0E=";
>    })
>  ]
> +++ optional (targetPlatform.isMusl && targetPlatform.isx86_32) ./libssp-noshared-musl32.patch

Why limit this to `isx86_32`? Alpine applies the same patch to all musl targets.
