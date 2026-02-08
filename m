From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] qt5: facelift
Date: Sun, 08 Feb 2026 13:01:18 +0000
Message-ID: <487372.c3867131695@nixpkgs.nixlore.dev>
In-Reply-To: <487372@nixpkgs.nixlore.dev>
References: <487372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487372#issuecomment-3867131695
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have a question: How come `qt5.qtdeclarative` builds fine now, with GCC 15 on branch `master`?

I was wondering about something along those lines. So, `{NIX_CFLAGS_COMPILE = "-H";  qmakeFlags = ["-d"];}` to the resque.

In native builds includes look like this:
```
. ../qml/compiler/qv4compiler_p.h
.. /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qstring.h
... /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qchar.h
.... /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qglobal.h
..... /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qatomic.h
...... /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qbasicatomic.h
....... /nix/store/***-qtbase-5.15.18-dev/include/QtCore/qatomic_cxx11.h
........ /nix/store/***-gcc-15.2.0/include/c++/15.2.0/atomic
......... /nix/store/***-gcc-15.2.0/include/c++/15.2.0/cstdint
```
But in cross builds I get this:
```
..... /nix/store/***-qtbase-aarch64-unknown-linux-gnu-5.15.18-dev/include/QtCore/qatomic.h
...... /nix/store/***-qtbase-aarch64-unknown-linux-gnu-5.15.18-dev/include/QtCore/qbasicatomic.h
....... /nix/store/***-qtbase-aarch64-unknown-linux-gnu-5.15.18-dev/include/QtCore/qatomic_bootstrap.h
........ /nix/store/***-qtbase-aarch64-unknown-linux-gnu-5.15.18-dev/include/QtCore/qgenericatomic.h
......... /nix/store/***-qtbase-aarch64-unknown-linux-gnu-5.15.18-dev/include/QtCore/qtypeinfo.h
```

Looks like `qatomic_cxx11.h` is disabled because of `QT_BOOTSTRAPPED`
https://github.com/qt/qtbase/blob/49adb85d34918034e0d6a4c23817407103fb9f73/src/corelib/thread/qbasicatomic.h#L46-L53

And the bootstrap build is forced by cross compilation:
https://github.com/qt/qtbase/blob/49adb85d34918034e0d6a4c23817407103fb9f73/mkspecs/features/qt_build_config.prf#L85-L86

NB: this is **not** what I'm doing with `bootstrapBuild` flag for `qtbase` package definition.

And maybe we should try and disable this `cross_compile` --> `force_bootstrap` dependency at least for some platforms?
