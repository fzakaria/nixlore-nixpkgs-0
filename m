From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Tue, 12 May 2026 10:29:19 +0000
Message-ID: <486645.c4429591236@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4429591236
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The env trick certainly works in my dev shell
```
$ which qmake                                                                                       
/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/bin/qmake
$ qmake -query
QT_SYSROOT:
QT_INSTALL_PREFIX:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2
QT_INSTALL_ARCHDATA:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2
QT_INSTALL_DATA:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2
QT_INSTALL_DOCS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/doc
QT_INSTALL_HEADERS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/include
QT_INSTALL_LIBS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib
QT_INSTALL_LIBEXECS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/libexec
QT_INSTALL_BINS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/bin
QT_INSTALL_TESTS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/tests
QT_INSTALL_PLUGINS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib/qt-6/plugins
QT_INSTALL_QML:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib/qt-6/qml
QT_INSTALL_TRANSLATIONS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/translations
QT_INSTALL_CONFIGURATION:
QT_INSTALL_EXAMPLES:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/examples
QT_INSTALL_DEMOS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/examples
QT_HOST_PREFIX:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2
QT_HOST_DATA:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2
QT_HOST_BINS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/bin
QT_HOST_LIBEXECS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/libexec
QT_HOST_LIBS:/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib
QMAKE_SPEC:linux-g++
QMAKE_XSPEC:linux-g++
QMAKE_VERSION:3.1
QT_VERSION:6.10.2
$ ls /nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib/libQt6Quick.prl
/nix/store/y93andwrq57bjxcjha8zg37aabch40a3-qt-custom-6.10.2/lib/libQt6Quick.prl
```
Any program trying to find Qt libs or config files based on information reported by `qmake -query` should work fine with that.
