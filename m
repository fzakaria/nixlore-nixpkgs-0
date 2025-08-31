From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: rewrite and cleanup
Date: Sun, 31 Aug 2025 12:59:34 +0000
Message-ID: <438851.c3240129957@nixpkgs.nixlore.dev>
In-Reply-To: <438851@nixpkgs.nixlore.dev>
References: <438851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438851#issuecomment-3240129957
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introducing netgen-mesher (depend on mpi4py) will definitely broke cross compilation. unless netgen-mesher has optional mpiSupport flag.

This is more than a ref pr for further cleanning up. You can pick up things you find important and commit changes.

e.g.
1. drop wrapGappHooks
2. fix freecad-utils.nix as it use legacy python311
3. wrap with --python-path instead of setting PYTHONPATH
4. netgen-mesher support (uncheck `legacy netgen`)
5. vtk -> python3Packages.vtk
6. drop gfortran, add microsoft-gsl
7. add gmsh to binPath, gmsh version info work correctly for me

Fixme if you have different opinion on these changes.
I will try spllitting commits later as it takes time.
