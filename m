From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 19 Aug 2025 21:00:09 +0000
Message-ID: <433252.c3202207856@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3202207856
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, I mean `cmakeBool`:
> 
> https://github.com/NixOS/nixpkgs/blob/ec3732e08ff4566510433122738856223b20fd35/pkgs/by-name/op/opencascade-occt/package.nix#L65

we can provide GLX header on darwin platform by adding buildInputs `GLX`, however another compilation error will happen complain missing some vtk/glx related header, cause we set VTK_USE_X=OFF on darwin platform, so its impossible to compile toolkit TKIVtkDraw.

We should disable this toolkit  on darwin platform. Maybe we can patch occt's CmakeList.txt to remove TKIVtkDraw from BUILD_TOOLKITS when VTK_USE_X is OFF
