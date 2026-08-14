From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Fri, 14 Aug 2026 02:29:08 +0000
Message-ID: <489021.c5288720952@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-5288720952
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using [`nur.repos.ilya-fedin.qt6ct`](https://github.com/ilya-fedin/nur-repository/tree/master/pkgs/qt6ct) for a while and it works just fine on 26.05.

FWIW, the intended way of use is
```
imports = [ nur-no-pkgs.repos.ilya-fedin.modules.qt6ct ];
qt.enable = true;
qt.platformTheme = "qt5ct";
```
That way it installs an overlay for the `pkgs.qt6ct` and expands the nixpkgs qt module to also set environment variables for QML apps to work properly.

The repo could be also added as a flake, in which case it looks like
```
inputs.ilya-fedin.url = "github:ilya-fedin/nur-repository";
...
imports = [ inputs.ilya-fedin.nixosModules.qt6ct ];
qt.enable = true;
qt.platformTheme = "qt5ct";
```
With the flake it's also possible to use the cache since nixpkgs is pinned
```
imports = [ inputs.ilya-fedin.nixosModules.cache ];
nur.ilya-fedin.cache.enable = true;
```
Though, given that qt6ct uses private Qt API and works only with the Qt version it's built with, it's likely better to not to use pinned nixpkgs/cache, especially is you're using not unstable (pinned nixpkgs tracks unstable), so
```
inputs.ilya-fedin.url = "github:ilya-fedin/nur-repository";
inputs.ilya-fedin.inputs.nixpkgs.follows = "nixpkgs";
...
imports = [ inputs.ilya-fedin.nixosModules.qt6ct ];
qt.enable = true;
qt.platformTheme = "qt5ct";
```
