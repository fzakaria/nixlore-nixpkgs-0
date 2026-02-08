From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] qt5: facelift
Date: Sun, 08 Feb 2026 13:55:00 +0000
Message-ID: <487372.c3867222372@nixpkgs.nixlore.dev>
In-Reply-To: <487372@nixpkgs.nixlore.dev>
References: <487372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487372#issuecomment-3867222372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: splits and merges. I'm also removing a couple of unused dependencies in the big `qtwebengine` commit, so I don't see why the small `qtdeclarative` commit should be treated differently.

The logic behind the commit separation suggestions is as under discussion here:

- https://github.com/NixOS/nixpkgs/pull/400934

The general rule of thumb I'm following is: Changes that are:

1. Sensible and improve (even minor) details
2. Don't cause a build failure

Should be split to different commits. In this case, the Nixpkgs tree is fully using GCC 15 now, and there is no point in reverting a commit that makes the build fail.

However I did not notice the qtwebengine also mixes changes that are not necessarily related to each other, so now that you are saying that, I think they too should be decoupled, to:

```
qt5.qtwebengine: apply python 3.12 patch like all other patches
qt5.qtwebengine: fix build with Gcc 15 (reverts 6e27bc915b374bfdc7cabe75018f16b6c623fa91)
qt5.qtwebengine: propagate less buildInputs
qt5.qtwebengine: use more system libraries
```

> Looks like `qatomic_cxx11.h` is disabled because of `QT_BOOTSTRAPPED` [qt/qtbase@`49adb85`/src/corelib/thread/qbasicatomic.h#L46-L53](https://github.com/qt/qtbase/blob/49adb85d34918034e0d6a4c23817407103fb9f73/src/corelib/thread/qbasicatomic.h#L46-L53)
> 
> And the bootstrap build is forced by cross compilation: [qt/qtbase@`49adb85`/mkspecs/features/qt_build_config.prf#L85-L86](https://github.com/qt/qtbase/blob/49adb85d34918034e0d6a4c23817407103fb9f73/mkspecs/features/qt_build_config.prf#L85-L86)
> 
> NB: this is **not** what I'm doing with `bootstrapBuild` flag for `qtbase` package definition.
> 
> And maybe we should try and disable this `cross_compile` --> `force_bootstrap` dependency at least for some platforms?

TBH I haven't managed to follow you there. I trust you have made the sensible changes, but maybe it would have been nice to explain it better in the commit message.
