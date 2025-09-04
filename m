From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate pcl/rtabmap from qt5 to qt6
Date: Thu, 04 Sep 2025 21:05:59 +0000
Message-ID: <440182.c3255672058@nixpkgs.nixlore.dev>
In-Reply-To: <440182@nixpkgs.nixlore.dev>
References: <440182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440182#issuecomment-3255672058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe that's a stupid question, but why not also overriding `vtk` in `pcl`'s main derivation?
> 
> This is a migration of the deleted line in all-packages.nix
> 
> ```
>   rtabmap = callPackage ../by-name/rt/rtabmap/package.nix {
>     pcl = pcl.override { vtk = vtkWithQt5; };
>   };
> ```
> 
> I tried to let pcl use vtkWithQt6 by default, however this will broke downstream package cloudcompare. So pcl should use vtk by default.
> 
> Note pcl propagate vtk (i am not sure about the propagation), if it propagate vtkWithQt6, all downstream packages relying on pcl will need to use qt6 otherwire findPackage(VTK REQUIRED) will fail during cmakeConfigurePhase.

Ok, thanks for the explanation.
