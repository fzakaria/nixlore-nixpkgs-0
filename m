From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 19 Aug 2025 21:14:59 +0000
Message-ID: <433252.c3202248400@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3202248400
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oops, I mean `cmakeBool`:
> > https://github.com/NixOS/nixpkgs/blob/ec3732e08ff4566510433122738856223b20fd35/pkgs/by-name/op/opencascade-occt/package.nix#L65
> 
> we can provide GLX header on darwin platform by adding buildInputs `GLX`, however another compilation error will happen complain missing some vtk/glx related header, cause we set VTK_USE_X=OFF on darwin platform, so its impossible to compile toolkit TKIVtkDraw.
> 
> We should disable this toolkit on darwin platform. Maybe we can patch occt's CmakeList.txt to remove TKIVtkDraw from BUILD_TOOLKITS when VTK_USE_X is OFF

I would prefer not to do any further patching unless we have know that the Draw framework will be used on Darwin with a VTK-enabled OCCT build. I have prior art of CadQuery unconditionally disabling the Draw module on macOS/Linux: https://github.com/CadQuery/ocp-build-system/blob/5ab1918e870820915c2a253025712905c12f22f1/.github/workflows/build-ocp.yml#L322

Of course, I'm happy to defer if you'd prefer to have Draw built :)
