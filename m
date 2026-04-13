From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Mon, 13 Apr 2026 14:07:44 +0000
Message-ID: <504125.c4237003490@nixpkgs.nixlore.dev>
In-Reply-To: <504125@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#issuecomment-4237003490
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ./run: line 3: /nix/build/nix-5016-519311699/source/qtquicktests/qtquicktests: No such file or directory
> ./run: line 3: exec: /nix/build/nix-5016-519311699/source/qtquicktests/qtquicktests: cannot execute: No such file or directory
> ```

Can you show the `buildPhase` output? The target for that *should* be getting built, but maybe the binary gets put somewhere / named something else…

Edit: Nvm, full logs are linked.

```
2026-04-13T13:48:50.1906770Z pyotherside> /nix/store/s7qlr26bmc6n4r607scz8iiwcg6yg4ic-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch arm64 -isysroot /nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=13 -o qtquicktests.app/Contents/MacOS/qtquicktests  qtquicktests.o   -F/nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/lib -F/nix/store/zmm73zccm79js7a4z541v00mh2x29vih-qtdeclarative-6.10.2/lib -framework QtGui -framework ImageIO -framework Metal -framework QtQml -framework QtNetwork -framework QtQuickTest -framework QtTest -framework Security -framework AppKit -framework ApplicationServices -framework Foundation -framework QtCore -framework IOKit -framework DiskArbitration -framework UniformTypeIdentifiers -framework OpenGL
```

*grr, Mac-isms…*
