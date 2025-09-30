From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 08:18:15 +0000
Message-ID: <447375.c3350595558@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#issuecomment-3350595558
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant to revisit freecad in detail, potentially adding a wrapper package that allows easily adding more python modules without eating a full rebuild. Until i find time for that, dropping `py-slvs` from freecad might be a decent enough stopgap solution.

I suggest we have two packages: freecad and freecad-unwrapped, freecad wrap freecad-unwrapped with flags `--python-path=${python-env}/${python3Packages.python.sitePackages}` (by which mean, we can drop the 0001-NIXOS-don-t-ignore-PYTHONPATH.patch) , also migrate freecad.makeCustomizable to just freecad.override.
