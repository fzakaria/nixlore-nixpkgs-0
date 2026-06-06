From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sat, 06 Jun 2026 21:52:42 +0000
Message-ID: <528151.c4640482087@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#issuecomment-4640482087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The general idea is that if it doesn't use `mkKdeDerivation`, it doesn't belong in `kdePackages`.

Hmm is that truly a good criterion? What do you think specifically about `qtstyleplugin-kvantum`? There's also `libsForQt5.qtstyleplugin-kvantum` so I'm pretty sure I can't use there `mkKdeDerivation` if we want to keep `libsForQt5.qtstyleplugin-kvantum`. Note that the Qt6 / KDE derivation depends on `kdePackages.kwindowsystem`.

I moved `fcitx5-{with-addons,configtool}` to top-level as they are also not very much KDE related. As for the other packages, I made them use `mkKdeDerivation` (and it introduces changes to the derivations but I chekced and they all still build).
