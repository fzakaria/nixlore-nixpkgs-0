From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Tue, 12 May 2026 10:20:16 +0000
Message-ID: <486645.c4429524720@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4429524720
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cxx-qt` runs `qmake -query` to get the install paths to find e.g. .prl files

I've been seeing a similar issue in a cxx-qt project I've been developing. I have it set up with a flake, which defines a dev shell and a package.

I use `qt6.env`:
```
let
    qtEnv = with pkgs.qt6; env "qt-custom-${qtbase.version}" [ qtdeclarative ];
in ...
```
to try to avoid the split-package issue.

In my dev shell, I use `shellHook` to set `QMAKE="${qtEnv}/bin/qmake"`. This works fine: the rust build calls `qmake` from the custom qt env, `qmake -query` reports the install paths inside the custom qt env, and the env contains all the Qt libraries and other files, where `cxx-qt` can find them. I can build and run my rust+cxx-qt application in the dev shell.

However, when I try to build my project as a nix derivation using it fails, complaining that e.g. `/nix/store/<hash>-qtbase-6.10.2/lib/libQt6Quick.prl` doesn't exist, even though I put `qtEnv` in `nativeBuildInputs`, not `qt6.qtbase`.

I _think_ it might be nixpkgs qmake setup hook that is explicitly setting `export QMAKE=@out@/bin/qmake` in `pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh`, but I'm not 100% sure. However, I do think that nixpkgs is doing _something_ wrong or unintuitive here. If I'm using `qt6.env` in my `nativeBuildInputs`, I don't think it should call `qmake` from `qtbase` instead of my qt env, since that reports the wrong Qt install paths and so breaks anything that relies on information reported by `qmake -query`.
