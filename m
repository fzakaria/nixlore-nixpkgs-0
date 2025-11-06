From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: improve FEM mesher logic
Date: Thu, 06 Nov 2025 08:36:20 +0000
Message-ID: <458943.rc2498014577@nixpkgs.nixlore.dev>
In-Reply-To: <458943.patch.01876952bb9c@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev> <458943.patch.01876952bb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943#discussion_r2498014577
X-GitHub-Login: GrimmTheShrimp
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

@qbisi this does in theory force the new netgen support. Version check works, but the mesher never actually finishes meshing. Do you have an idea what i might be missing?
