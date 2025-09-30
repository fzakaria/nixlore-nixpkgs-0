From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 08:08:45 +0000
Message-ID: <447375.c3350548867@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#issuecomment-3350548867
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: `py-slvs` is broken still (cmake 4 too, though i would _like_ to unvendor `solvespace` while fixing it), so freecad on staging-next is still broken. I guess a build against master will have to suffice.

Can we drop py-slvs from freecad's builtin python module, By searching freecad's source, there's only one matching case in "src/Mod/AddonManager/ALLOWED_PYTHON_PACKAGES.txt" that mark py-slvs as an allowed package to be installed. In fact, py-slvs is solely a python module used only by out-of-tree addon assembly3. 

Still, cc @traversaro , we can customize freecad with makeCustomizable to add py-slvs to freecad's environment.
