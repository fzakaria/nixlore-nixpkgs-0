From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 16:16:58 +0000
Message-ID: <451074.rc2426785132@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426606636@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426606636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426785132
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

Needs https://github.com/FreeCAD/FreeCAD/commit/8a7314631131339d58d3b00626875969a5298bd2 for that to work. We could fetch that patch though.
