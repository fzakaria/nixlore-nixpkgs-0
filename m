From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Mon, 11 Aug 2025 07:04:03 +0000
Message-ID: <431206.c3173496195@nixpkgs.nixlore.dev>
In-Reply-To: <431206@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#issuecomment-3173496195
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. In fact we can safely remove mpi in BuildInputs no matter how we set FREECAD_USE_SMESH.
2. Setting `FREECAD_USE_SMESH = OFF`  does not work, switch to `BUILD_FEM = OFF` instead. see https://github.com/FreeCAD/FreeCAD/blob/79738eec3812b2a85cdf7a8a145dcd8f3f28eaaf/cMake/FreeCAD_Helpers/InitializeFreeCADBuildOptions.cmake#L191.
3. Build_FEM require `hdf5, vtk, medfile`

The whole salomePackages sucks.
