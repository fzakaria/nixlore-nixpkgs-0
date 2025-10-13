From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 15:01:14 +0000
Message-ID: <451074.rc2426606636@nixpkgs.nixlore.dev>
In-Reply-To: <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426606636
X-GitHub-Login: GrimmTheShrimp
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

https://github.com/user-attachments/assets/bbca3b89-e0cd-4cc7-bd89-2405a8046c77
`gmsh` version reporting is broken now. Please put this patch back.

> I can still see gmsh info without this postPatch.

What exactly did you test here?

(make a simple solid, then switch to FEM mode, Mesh -> "FEM mesh from shape by gmsh" -> "Gmsh version")
