From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Fri, 30 Oct 2026 11:35:15 +0000
Message-ID: <528088.c6521663280@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#issuecomment-6521663280
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @Artturin for raising these concerns... I think I will need to open a single PR that will include changes from all of the mentioned PRs, and make sure that both pyqt6 and pyqt5 continue to cross compile - spreading the changes across so many PRs is not helpful. For reference, I intend this PR to include these changes:
> 
>     * Fix pyqt6 cross compilation, without changing anything else in `qt6-packages.nix` or the way it is called in `all-packages.nix` - something similar to [a2440fb](https://github.com/NixOS/nixpkgs/commit/a2440fb078b98dbc2a40260675284cf476def57a)
> 
>     * Cherry pick all commits from [qt6Packages: avoid using kdePackages #528151](https://github.com/NixOS/nixpkgs/pull/528151)
> 
>     * Apply in a single commit the changes from here, and from [qt6/kde: use scopes properly #533069](https://github.com/NixOS/nixpkgs/pull/533069) .
> 
> 
> Hence I will not close this, but merge only the trivial `stdenv` argument removal. Will update here of the above PR when it is ready, for anyone subscribed here.

Sadly pyqt5 hasn't been able to cross-compile for a long time due to at least qtsvg https://github.com/NixOS/nixpkgs/issues/269756
and pyqt6 too has broken deps qtwebengine(fails in configurePhase) qtquick3d(fails in installPhase) qtlocation(fails in installPhase) qtquicktimeline (fails in installPhase) (I'm debugging qtquicktimeline, the issue is actually in qtdeclarative)
