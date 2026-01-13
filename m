From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: apply patch to fix include
Date: Tue, 13 Jan 2026 02:32:33 +0000
Message-ID: <479489.rc2684587643@nixpkgs.nixlore.dev>
In-Reply-To: <479489.patch.320fe51b1a77@nixpkgs.nixlore.dev>
References: <479489@nixpkgs.nixlore.dev> <479489.patch.320fe51b1a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479489#discussion_r2684587643
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -29,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  patches = [
> +    (builtins.fetchurl {
> +      url = "https://patch-diff.githubusercontent.com/raw/gyunaev/karlyriceditor/pull/38.patch";
> +      sha256 = "sha256:1jclphf82y3d5c9nql2wjyy9lzpwrj7vajsl4aa4fj02d90b58ax";
> +    })
> +  ];

For small patches like this, you may directly inline it:
```suggestion
  postPatch = ''
    # https://github.com/gyunaev/karlyriceditor/pull/38
    sed -ie "24i #include <QElapsedTimer>" src/videogenerator.h
  '';
```
