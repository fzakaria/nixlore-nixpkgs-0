From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.kirigami
Date: Fri, 21 Nov 2025 09:32:22 +0000
Message-ID: <450720.c3562163664@nixpkgs.nixlore.dev>
In-Reply-To: <450720@nixpkgs.nixlore.dev>
References: <450720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450720#issuecomment-3562163664
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is caused by Qt's QML AOT compiler `qmlcachegen` generating inconsistent symbol tables across rebuilds. 
> 
> Looks like when it encounters `Math.floor()`, it sometimes optimizes it to use the C standard library `floor()` function, but not always.

Uh-huh.

> See related: https://bugreports.qt.io/browse/QTBUG-121643 https://bugreports.qt.io/browse/QTBUG-115159
> 
> Possibly related: [#458839](https://github.com/NixOS/nixpkgs/issues/458839)

Those are excellent references, thanks

> We have to disable QML cachegen using the cmake flag`-DQT_QML_NO_CACHEGEN=TRUE`.

I understand the cache is actually useful ;), so this is perhaps not something to merge (and instead to help fix upstream). However, it might still be valuable to confirm cachegen is indeed the (only?) problem.

On your 7b3d296fc705ca1582f16e63d645844334fc51bc on x86-linux:

```
$ nix-build . -A kdePackages.kirigami
$ nix hash path /nix/store/xjqfpiw252a9v9r02zmc3hs2s93v41ic-kirigami-wrapped-6.20.0
sha256-Y4yguY1/qQoCincAD4EcDs/Kp4y69dNjYLoeT1Mf58o=
```

Do you get the same?
