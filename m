From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 05:24:40 +0000
Message-ID: <433252.c3186953482@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3186953482
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If both python3Packages.vtk and vtk are available, we are refering to python3Packages.vtk first when using inputs vtk in python3Packages scope. What we really need in cadquery-ocp is the vanilla pkgs.vtk that dont have mpiSupport/pythonSupport/qtSupport.
> 
> By adding a variant of opencascade-occtWithVtk in all-packages.nix we can use opencascade-occtWithVtk in cadquery-ocp directly and avoid using vtkWithoutMPI.
> 
> Also, adding variant opencascade-occtWithVtk makes this standalone pull request complete and we can check we do build opencascade-occtWithVtk by ofborg ci or running nixpkgs-review.

Yes, but unless I'm missing something we need `pythonSupport` for `vtk` in `cadquery-ocp`? `build123d` depends on a `vtk` with `pythonSupport`. Unless we use different `vtk` derivations between `build123d` and `cadquery-ocp`?
