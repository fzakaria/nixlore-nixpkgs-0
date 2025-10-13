From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 15:37:02 +0000
Message-ID: <451074.rc2426693155@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426606636@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426606636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426693155
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -120,9 +117,11 @@ freecad-utils.makeCustomizable (
>        })
>      ];
>  
> +    # uncheck 'Legacy Netgen' as it is known broken on linux platform
> +    # https://github.com/FreeCAD/FreeCAD/pull/23387
>      postPatch = ''
> -      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
> -        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'

```
    qtWrapperArgs =
      let
        binPath = lib.makeBinPath [
          libredwg
          which # for locating tools
          gmsh
        ];
      in
      [
        "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
        "--prefix PATH : ${binPath}"
        "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
      ];
```
I though adding gmsh to binPath will work as a replacement of the postPath.
