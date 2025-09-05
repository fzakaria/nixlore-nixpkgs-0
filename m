From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 05 Sep 2025 01:38:53 +0000
Message-ID: <433247.rc2323907092@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2314741201@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2314741201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2323907092
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch b/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch

Can we build pythonPackages.cadquery-ocp with only one derivation,
Ref (might get 502 bad gateway as the server is unstable):
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-ocp-git
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-ocp

Building pythonPackages.cadquery-ocp is essentially copy *.so from pybound-ocp to ${python.sitePackages}. We can add metaInfo like python3Packages.vtk does.
https://github.com/NixOS/nixpkgs/blob/d0fc30899600b9b3466ddb260fd83deb486c32f1/pkgs/development/libraries/vtk/generic.nix#L238-L251
By which mean, we can avoid use of ocp-build-system.
