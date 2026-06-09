From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-graph: 3.0.7 -> 3.0.8
Date: Tue, 09 Jun 2026 20:28:15 +0000
Message-ID: <527094.rc3383647060@nixpkgs.nixlore.dev>
In-Reply-To: <527094.patch.79d37421dc62@nixpkgs.nixlore.dev>
References: <527094@nixpkgs.nixlore.dev> <527094.patch.79d37421dc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527094#discussion_r3383647060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -53,6 +63,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    preBuild = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags Qt6WebEngineWidgets)"
> +    export NIX_LDFLAGS="$NIX_LDFLAGS $(pkg-config --libs Qt6WebEngineWidgets)"
> +    export QMAKEPATH="${qt6.qtbase}/lib:${qt6.qtwebengine}/lib"

```suggestion
    export QMAKEPATH="${lib.getLib qt6.qtbase}/lib:${lib.getLib qt6.qtwebengine}/lib"
```
