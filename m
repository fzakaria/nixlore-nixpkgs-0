From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{qscintilla,pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Fri, 24 Jul 2026 20:37:37 +0000
Message-ID: <544955.c5074171388@nixpkgs.nixlore.dev>
In-Reply-To: <544955@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955#issuecomment-5074171388
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.pyqt6-qscintilla` and `qgis` are failing on `aarch64-darwin` due to broken `qtwebengine`.
```
In file included from ../../../../../src/3rdparty/chromium/third_party/abseil-cpp/absl/base/internal/spinlock.cc:15:
../../../../../src/3rdparty/chromium/third_party/abseil-cpp/absl/base/internal/spinlock.h:32:10: fatal error: 'atomic' file not found
   32 | #include <atomic>
      |          ^~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
FAILED: [code=1] src/pdf/Release/arm64/QtPdf.stamp src/pdf/Release/arm64/QtPdf /nix/store/d1yqgbgiznydbvrvgv0yhmv93zk8k410-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64/QtPdf.stamp /nix/store/d1yqgbgiznydbvrvgv0yhmv93zk8k410-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64/QtPdf
cd /nix/store/d1yqgbgiznydbvrvgv0yhmv93zk8k410-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf && /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/bin/cmake -E env NODEJS_EXECUTABLE=/nix/store/65mlrm3ha0crp7d6rvngsi68lgzi2qlv-nodejs-24.18.0/bin/node /nix/store/959q7v6qsymbivk8fhc4biw5s058dy9g-ninja-1.13.2/bin/ninja -j2 -C /nix/store/d1yqgbgiznydbvrvgv0yhmv93zk8k410-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64 QtPdf
ninja: build stopped: subcommand failed.
error: build of '/nix/store/wv1s78sdzbw66gbs5p139vpkass1zdal-qtwebengine-6.11.1.drv' on 'ssh-ng://imincik@darwin-build-box.nix-community.org' failed: Cannot build '/nix/store/wv1s78sdzbw66gbs5p139vpkass1zdal-qtwebengine-6.11.1.drv'.
```
