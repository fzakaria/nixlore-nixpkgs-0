From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: improve FEM mesher logic
Date: Thu, 06 Nov 2025 22:32:46 +0000
Message-ID: <458943.rc2501069896@nixpkgs.nixlore.dev>
In-Reply-To: <458943.rc2498014577@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev> <458943.rc2498014577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943#discussion_r2501069896
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -129,20 +157,19 @@ freecad-utils.makeCustomizable (
> [...]
> +      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
> +      "--prefix PATH : ${lib.makeBinPath externalTools}"
> +      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonCoreDeps}"
> +
> +      # use new python netgen bindings instead of shelling to binary
> +      "--add-flag '--set-config'"
> +      "--add-flag UseLegacyNetgen"
> +      "--add-flag 0"

Still, you can fallback to vendor the patch https://github.com/FreeCAD/FreeCAD/pull/23387/commits/71e73f18133ca3cb28305ad24fc3e881eef95915, the original [commit](https://github.com/FreeCAD/FreeCAD/commit/307915f99772d3635155c3124fc7b481d1eb0c02) did not work cause the default value for UseLegacyNetgen is unset and we have to modify src/Mod/Fem/femcommands/commands.py too.
