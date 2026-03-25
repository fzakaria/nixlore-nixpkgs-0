From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.0.2 -> 1.1.0
Date: Wed, 25 Mar 2026 10:25:17 +0000
Message-ID: <503302.rc2987235021@nixpkgs.nixlore.dev>
In-Reply-To: <503302.patch.389a4006b26c@nixpkgs.nixlore.dev>
References: <503302@nixpkgs.nixlore.dev> <503302.patch.389a4006b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503302#discussion_r2987235021
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -98,33 +96,7 @@ freecad-utils.makeCustomizable (
> [...]
> -        url = "https://github.com/FreeCAD/FreeCAD/commit/60aa5ff3730d77037ffad0c77ba96b99ef0c7df3.patch?full_index=1";
> -        hash = "sha256-K6PWQ1U+/fsjDuir7MiAKq71CAIHar3nKkO6TKYl32k=";
> -      })
> -    ];
> -
> -    postPatch = ''
> -      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
> -        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'

Why was this removed?

```suggestion
      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
        --replace-fail 'self.gmsh_bin = ""' 'self.gmsh_bin = "${lib.getExe gmsh}"'
```
