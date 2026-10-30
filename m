From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Fri, 30 Oct 2026 10:24:44 +0000
Message-ID: <528088.c6520447899@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#issuecomment-6520447899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Artturin for raising these concerns... I think I will need to open a single PR that will include changes from all of the mentioned PRs, and make sure that both pyqt6 and pyqt5 continue to cross compile - spreading the changes across so many PRs is not helpful. For reference, I intend this PR to include these changes:

- Fix pyqt6 cross compilation, without changing anything else in `qt6-packages.nix` or the way it is called in `all-packages.nix` - something similar to https://github.com/NixOS/nixpkgs/commit/a2440fb078b98dbc2a40260675284cf476def57a
- Cherry pick all commits from https://github.com/NixOS/nixpkgs/pull/528151
- Apply in a single commit the changes from here, and from https://github.com/NixOS/nixpkgs/pull/533069 .

Hence I will not close this, but merge only the trivial `stdenv` argument removal. Will update here of the above PR when it is ready, for anyone subscribed here.
