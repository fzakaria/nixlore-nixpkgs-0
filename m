From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: propagate libxcursor
Date: Sat, 21 Mar 2026 04:37:47 +0000
Message-ID: <501661.c4102246799@nixpkgs.nixlore.dev>
In-Reply-To: <501661@nixpkgs.nixlore.dev>
References: <501661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501661#issuecomment-4102246799
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for f3d, maybe it's better to use vtk_9_6.vtkPackages.openusd that disable materialX support (i am not sure if f3d need this). And we can remove the buildInputs libxt/onetbb cause they should be propagated by openusd. Note in our case, onetbb is propagated by vtk_9_6, libxt no longer needed to be propagted for vtk_9_6.vtkPackages.openusd without materialX support.

Note f3d have pythonBinding, we can put vtk, python3Packages, openusd, pythonSupport in the f3dPackages scope.
