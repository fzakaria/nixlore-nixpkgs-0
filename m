From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 17:06:40 +0000
Message-ID: <451074.rc2426884095@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426606636@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426606636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426884095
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

The patch can not be easily apply to 1.0.2. We can fix it in v1.1. I will drop the gmsh related commit.
