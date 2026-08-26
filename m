From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: build with cmake
Date: Wed, 26 Aug 2026 20:45:51 +0000
Message-ID: <556732.rc3866589635@nixpkgs.nixlore.dev>
In-Reply-To: <556732.rc3864228529@nixpkgs.nixlore.dev>
References: <556732@nixpkgs.nixlore.dev> <556732.rc3864228529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556732#discussion_r3866589635
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -26,53 +26,60 @@
> [...]
> +  ];
>  
> -    patchShebangs ./tools/splitconfig.py
> -    # Needed for autoreconfHook
> -    patchShebangs tools/*.py
> +  postInstall = ''
> +    # cmake somehow messes up that file so make it manually
> +    substitute $src/libpqxx.pc.in $out/lib/pkgconfig/libpqxx.pc \

<s>the original libpqxx.pc.in somehow gets removed in the configurephase resulting in a libpqxx.pc like this</s>

the original libpqxx.pc generation creates a garbled up file like this in the configurePhase
```
prefix=/nix/store/8qn7q7r5f2m613caf5ac72cx52zrriyj-libpqxx-7.10.7
exec_prefix=${prefix}
libdir=${prefix}//nix/store/8qn7q7r5f2m613caf5ac72cx52zrriyj-libpqxx-7.10.7/lib
includedir=${prefix}//nix/store/28a8cdpz1s5m9wddf46imdyh6xk04kbs-libpqxx-7.10.7-dev/include
Name: libpqxx
Description: C++ client API for the PostgreSQL database management system.
Version: 7.10.7
Requires.private: libpq
Libs: -L${prefix}//nix/store/8qn7q7r5f2m613caf5ac72cx52zrriyj-libpqxx-7.10.7/lib -lpqxx
Cflags: -I${prefix}//nix/store/28a8cdpz1s5m9wddf46imdyh6xk04kbs-libpqxx-7.10.7-de
```
any idea what might cause this?

<s>otherwise i could probably do `postPatch = "cp libpqxx.pc.in libpqxx.pc.in.bkp";` to preserve the original file with patches</s>
