From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: reduce Qt dependencies
Date: Tue, 27 Oct 2026 15:09:38 +0000
Message-ID: <579670.c6445625622@nixpkgs.nixlore.dev>
In-Reply-To: <579670@nixpkgs.nixlore.dev>
References: <579670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579670#issuecomment-6445625622
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak hm, the build on x86_64 machine is failing in my case (commit `8e55db958ba4ac9cedc57b1e27dc0cf06a5db8bd`, running `nix-build -A fulcrum`:

```
Note: When linking against OpenSSL, you can override the default                                                                                                                                 [0/1884]
library names through OPENSSL_LIBS.
For example:
    OPENSSL_LIBS='-L/opt/ssl/lib -lssl -lcrypto' ./configure -openssl-linked

ERROR: Feature 'opengl-desktop' was enabled, but the pre-condition '(config.win32 && !config.winrt && !features.opengles2 && (config.msvc || libs.opengl))
                          || (!config.watchos && !config.win32 && !config.wasm && libs.opengl)' failed.

ERROR: The OpenGL functionality tests failed!
You might need to modify the include and library search paths by editing QMAKE_INCDIR_OPENGL[_ES2],
QMAKE_LIBDIR_OPENGL[_ES2] and QMAKE_LIBS_OPENGL[_ES2] in the mkspec for your platform.
error: Cannot build '/nix/store/m4ikkh1k7m633vx793m0xn47ra35f4w2-qtbase-5.15.19.drv'.
       Reason: builder failed with exit code 3.
       Output paths:
         /nix/store/bvzzxprf5cgnid4wm9r9klkgh9bm0123-qtbase-5.15.19-dev
         /nix/store/g3ynmrq9rk5v04ywfm2g91lyffy9rivi-qtbase-5.15.19
         /nix/store/jhrmdgqynakx8ih4bmd4rllx2paak2m6-qtbase-5.15.19-bin
       Last 25 log lines:
       >   OCI (Oracle) ........................... no
       >   ODBC ................................... no
       >   PostgreSQL ............................. no
       >   SQLite2 ................................ no
       >   SQLite ................................. yes
       >     Using system provided SQLite ......... yes
       >   TDS (Sybase) ........................... no
       > Qt Testlib:
       >   Tester for item models ................. yes
       >
       > Note: Also available for Linux: linux-clang linux-icc
       >
       > Note: -optimized-tools is not useful in -release mode.
       >
       > Note: When linking against OpenSSL, you can override the default
       > library names through OPENSSL_LIBS.
       > For example:
       >     OPENSSL_LIBS='-L/opt/ssl/lib -lssl -lcrypto' ./configure -openssl-linked
       >
       > ERROR: Feature 'opengl-desktop' was enabled, but the pre-condition '(config.win32 && !config.winrt && !features.opengles2 && (config.msvc || libs.opengl))
       >                           || (!config.watchos && !config.win32 && !config.wasm && libs.opengl)' failed.
       >
       > ERROR: The OpenGL functionality tests failed!
       > You might need to modify the include and library search paths by editing QMAKE_INCDIR_OPENGL[_ES2],
       > QMAKE_LIBDIR_OPENGL[_ES2] and QMAKE_LIBS_OPENGL[_ES2] in the mkspec for your platform.
       For full logs, run:
         nix log /nix/store/m4ikkh1k7m633vx793m0xn47ra35f4w2-qtbase-5.15.19.drv
error: Cannot build '/nix/store/gvd0n454dkcp61gghj2xdm323zd5krih-fulcrum-2.1.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x4z8jdc0dn5q6rjap6brvxl50f49mbzj-fulcrum-2.1.4
```
