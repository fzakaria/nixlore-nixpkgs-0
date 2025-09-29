From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 14:39:35 +0000
Message-ID: <433247.rc2388238788@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384434505@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384434505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2388238788
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +
> +      mkdir $out
> +      cp ./*.so $out/
> +
> +      runHook postInstall
> +    '';
> +
> +    dependencies = [ vtk ];

it should be in 
```
      (mkPythonMetaPackage {
        inherit (finalAttrs) pname version meta;
        dependencies = [ vtk ];
      })
```
