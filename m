From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ocenaudio_3.15.3_=E2=86=92_3.18.2?=
Date: Sat, 20 Jun 2026 09:49:55 +0000
Message-ID: <507683.c4757224056@nixpkgs.nixlore.dev>
In-Reply-To: <507683@nixpkgs.nixlore.dev>
References: <507683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507683#issuecomment-4757224056
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has a bad luck, I gave up waiting for updates and bug fixes, so I took control of it myself. @Kreevoz you can too. Replace the `ocenaudio` in your packages to `(pkgs.callPackage ./pkgs/ocenaudio.nix {})`, and put this file:

##  ./pkgs/ocenaudio.nix
```
{ ocenaudio, fetchurl }:

ocenaudio.overrideAttrs (old: rec {
  # https://www.ocenaudio.com/fileinfo/ocenaudio_debian13.deb
  version = "3.19.4";

  src = fetchurl {
    name = "ocenaudio.deb";
    url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian13.deb?version=v${version}";

    # nix hash to-sri --type sha256 $(nix-prefetch-url 'https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian13.deb?version=v3.19.4')
    hash = "sha256-qk4+M7QVOwGnI/d5++Mv+sHaPgU/n81OOLiJIVLjGcI=";
  };

  autoPatchelfIgnoreMissingDeps = [
    "libqtocenai.so.*"
    "libqtocencore.so.*"
  ];
})

```

I'm thinking of asking maintainers to let be support this package, but I don't know the requirements yet...


don't as me about `autoPatchelfIgnoreMissingDeps`, I don't know, I had dependency errors and fixed them on my side, maybe it's not required already.
