From: "sparklost" <sparklost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endcord: init at 1.4.2
Date: Mon, 29 Jun 2026 23:43:55 +0000
Message-ID: <521999.c4838537635@nixpkgs.nixlore.dev>
In-Reply-To: <521999@nixpkgs.nixlore.dev>
References: <521999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521999#issuecomment-4838537635
X-GitHub-Login: sparklost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
While endcord is python project, it is not supposed to be installed as python package.
I wrote very detailed guide for package maintainers [here](https://github.com/sparklost/endcord?tab=contributing-ov-file#build-steps-for-package-maintainers).

There are several reasons why to build it into binary. If its installed as python package:
- It will use system python which is often unoptimized. Instead endcord should use custom built python with clang and custom compile args for maximum performance.
- It will be interpreted at runtime, which is unnecessary waste of CPU, instead endcord should be built with nuitka that compiles it as C code using custom compile args.
- It will use system ncurses which is usually outdated. Instead, latest version should be built together with cpython.
- Numpy must also be built locally with custom compile args and clang - because it will exclude openblas - unused dependency that uses too much storage space
- Cython modules must also be built with custom compile args and with clang, so they are maximally optimized and reduced size
- Finally if endcord is built into binary, it will use much less storage: venv uses ~260MB, while binaries only ~50MB for full and ~17MB for lite.

Endcord should also be provided as 2 packages: endcord-full or just `endcord` and `endcord-lite`.

Also new version [1.5.0](https://github.com/sparklost/endcord/releases/tag/1.5.0) is released.
