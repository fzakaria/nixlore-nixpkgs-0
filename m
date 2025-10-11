From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Sat, 11 Oct 2025 21:18:05 +0000
Message-ID: <451074.rc2423135810@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2423133611@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2423133611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2423135810
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -120,9 +117,11 @@ freecad-utils.makeCustomizable (
> [...]
>  
> +    # uncheck 'Legacy Netgen' as it is known broken on linux platform
> +    # https://github.com/FreeCAD/FreeCAD/pull/23387
>      postPatch = ''
> -      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
> -        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'
> +      substituteInPlace src/Mod/Fem/Gui/Resources/ui/DlgSettingsNetgen.ui \
> +      --replace-fail "true" "false"

This DlgSettingsNetgen.ui is specified for 'Legacy Netgen' checkbox, there will be no other true/false in this file.
Also, i think we can remove this substitution by v1.2. There won't be any other changes to DlgSettingsNetgen.ui between v1.0.2 ... v1.2
