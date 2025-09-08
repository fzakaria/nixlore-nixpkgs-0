From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Mon, 08 Sep 2025 08:56:46 +0000
Message-ID: <439258.c3265283873@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3265283873
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, @OPNA2608, it shouldn’t be meaningfully more expensive than any other given GHC build

> (Also, consider applying for access to the [community builders](https://nix-community.org/community-builders/) if you’d like time‐shared access to big machines to test Nixpkgs builds on? They have an Ampere, although of course one must be responsible with the shared resources.)

I have a decently beefy workstation at home that I usually do such things on, It just didn't fit into my backpack. Or it would've crushed my back :).

I only suggested Ampere specifically because there were mentions of one of those being at NixCon, and I imagine it'd be a fair lot beefier than my PineBook Pro without a battery to support higher power draw. I managed to sit down and mess around abit with that machine on Sunday, but most of that time went into trying to get networking... *working*, and we didn't get the build done in time.

I'll leave the community builders to community members with bigger needs, for more important things, and for more urgent stuff. Right now this was just bad timing for me, I just didn't expect to be asked to do that big of a build during NixCon ^^*"*.

I'll be back home from NixCon later today, and give it a try on my workstation at home. My return trip has been *quite a mess* thanks to DB, so I'll try to empty my head in abit and get some more rest...

> unless you mean that we don’t have the cross toolchain for it cached

Checked on `nixpkgs-unstable` a day or two ago, didn't seem cached - wanted to build `powerpc64-unknown-linux-gnuabielfv1-gcc` etc on my local machine. The toolchain for the ELFv2 target wasn't cached either. But I'm on an aarch64-linux machine, so that might not help... Cross-compiling from ARM to something else seems like abit of an unusual thing to do :)

> in which case I think it would be reasonable to ensure that gets built on Hydra like we do many other cross toolchains

Do you happen to know what would need to be done to enable that? Or if those toolchains are only getting prebuilt for x86_64, and not ARM... I guess that's fine then.

> I guess what you’d actually want to cross‐build is a *static* `haskell.compiler.ghc94`, so that it can be fetched from a FOD without Nixpkgs dependencies? I’m not sure if GHC supports being built statically, though, especially since that would involve Musl.

Gave `pkgsStatic.haskell.compiler.ghc94` a try last night:
```
"inplace/bin/mkdirhier" ghc/stage2/build/tmp//.
/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/bin/sphinx-build -b html -d docs/users_guide/.doctrees-html -w docs/users_guide/.log -n -D latex_paper_size=letter docs/users_guide docs/users_guide/build-html/users_guide
/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/bin/sphinx-build -b man -d docs/users_guide/.doctrees-man docs/users_guide docs/users_guide/build-man
Traceback (most recent call last):
Traceback (most recent call last):
  File "/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/bin/.sphinx-build-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/bin/.sphinx-build-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/cmd/build.py", line 476, in main
    locale.setlocale(locale.LC_ALL, '')
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bdxk8s5xs8zwf9ciimj5hv3kk0s3ygs8-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/cmd/build.py", line 476, in main
    locale.setlocale(locale.LC_ALL, '')
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/locale.py", line 615, in setlocale
    return _setlocale(category, locale)
  File "/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/locale.py", line 615, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
locale.Error: unsupported locale setting
make[1]: *** [docs/users_guide/ghc.mk:16: docs/users_guide/build-html/users_guide/index.html] Error 1
```
