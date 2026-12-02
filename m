From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Try url list if flat hash does not match
Date: Wed, 02 Dec 2026 16:54:43 +0000
Message-ID: <583813.c7352633521@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813#issuecomment-7352633521
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note:** the version of nixpkgs this pr is based on doesn't have mirrors for QT, as they were added later, so you have to rebase

Cherry-picking onto `master`:
```
> nix-build -A kdePackages.qtwebengine.src --option substitute false
this derivation will be built:
  /nix/store/qfhc84y8vl5zirh95yjvfklzvzykkndv-source.drv
building '/nix/store/qfhc84y8vl5zirh95yjvfklzvzykkndv-source.drv'...

trying https://download.qt.io/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz
curl: (7) Failed to connect to download.qt.io:443
error: cannot download source from any mirror
error: Cannot build '/nix/store/qfhc84y8vl5zirh95yjvfklzvzykkndv-source.drv'.
       Reason: builder failed with exit code 1.
```

Without this change:
```
> nix-build -A kdePackages.qtwebengine.src --option substitute false
this derivation will be built:
  /nix/store/pzx6v067mrz8wbyjdvy91zzsyy30pf7w-source.drv
building '/nix/store/pzx6v067mrz8wbyjdvy91zzsyy30pf7w-source.drv'...

trying https://download.qt.io/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz
trying https://www.mirrorservice.org/sites/download.qt-project.org/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz
curl: (22) The requested URL returned error: 404
trying https://qt-mirror.dannhauer.de/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  2 555.1M   2 14.02M   0      0 12.81M      0   00:43   00:01   00:42 14.02M
  5 555.1M   5 29.69M   0      0 14.17M      0   00:39   00:02   00:37 14.84M
```
