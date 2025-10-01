From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: temporarily remove broken py-slvs
Date: Wed, 01 Oct 2025 11:35:58 +0000
Message-ID: <447676.c3355911611@nixpkgs.nixlore.dev>
In-Reply-To: <447676@nixpkgs.nixlore.dev>
References: <447676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447676#issuecomment-3355911611
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to upgrade the cmake_minimum_required to at least 3.5 (3.10 recommended for full compatibility with cmake v4) in ~~your fork of solvespace~~  (sorry i thought you were the upstream author of py-slvs) https://github.com/realthunder/solvespace/tree/73a181b000d999cdab2e03f548bd86ee0b6bd7e7 .
If you can fixup the cmake_minimum_required error, it would be better we keep py-slvs.

Btw, i think py-slvs is a non-essenstiall python module of FreeCAD required by plugin assembly3.
In that case, i would suggest to use freecad.customize implemented in https://github.com/NixOS/nixpkgs/pull/347776.
However, freecad.customize is for now broken since it use the old python311Packages.
https://github.com/NixOS/nixpkgs/blob/a77b87719ff11d3d7ea2439c406361b6b0c4c56a/pkgs/by-name/fr/freecad/freecad-utils.nix#L1-L8
We will later implement a new interface freecad.override similar to freecad.customize that correctly wrap the freecad-unwrapped package.
