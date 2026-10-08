From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.sqlite: fix install phase
Date: Thu, 08 Oct 2026 01:43:49 +0000
Message-ID: <571224.c6050449810@nixpkgs.nixlore.dev>
In-Reply-To: <571224@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224#issuecomment-6050449810
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What attribute path and nixpkgs commit do you use when you get the error? On nixpkgs master ([44039ae](https://github.com/NixOS/nixpkgs/commit/44039ae7899749d826db572e19cc8dcf6bf532ce)) building `pkgsi686Linux.unixodbcDrivers.sqlite`, the build succeeds for me.

@mdaniels5757

The attribute path is `pkgsi686Linux.unixodbcDrivers.sqlite`. The `nixpkgs-master` commit is `24f6044f7e6af104f99980b64b239f0fe511fda3`.

My GitHub Actions CI runner consistently fails during the upstream `install-3` target. The `libtool` command attempts to copy the `.so` files before the output directory exists.

Here is the exact failure from the CI log:

```text
sqlite-connector-odbc> install flags: SHELL=/nix/store/xc8yfihkxaqc8q4hyzida16dqb9yh7m0-bash-5.3p15/bin/bash install-3
sqlite-connector-odbc> ./libtool --mode=install /nix/store/0vfshqc2haj8ilhxn017x1zvdkh3isx8-coreutils-9.11/bin/install -c \
sqlite-connector-odbc>           libsqlite3odbc.la /nix/store/arm5vndjx76rk8ia2rvww25w75067d95-sqlite-connector-odbc-0.99991/lib/odbc
sqlite-connector-odbc> libtool: install: /nix/store/0vfshqc2haj8ilhxn017x1zvdkh3isx8-coreutils-9.11/bin/install -c .libs/libsqlite3odbc-0.99991.so /nix/store/arm5vndjx76rk8ia2rvww25w75067d95-sqlite-connector-odbc-0.99991/lib/libsqlite3odbc-0.99991.so
sqlite-connector-odbc> install: cannot create regular file '/nix/store/arm5vndjx76rk8ia2rvww25w75067d95-sqlite-connector-odbc-0.99991/lib/libsqlite3odbc-0.99991.so': No such file or directory
sqlite-connector-odbc> make: *** [Makefile:156: install-3] Error 1
```

The explicit `installPhase` uses the `install -D` command to create directories automatically. This makes the build robust and removes the hacky `mv` step currently used in `postInstall`.
