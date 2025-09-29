From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: support cross compilation
Date: Mon, 29 Sep 2025 18:41:41 +0000
Message-ID: <447041.rc2388906624@nixpkgs.nixlore.dev>
In-Reply-To: <447041.patch.eb6578e1e620@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev> <447041.patch.eb6578e1e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041#discussion_r2388906624
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -51,13 +58,8 @@ qtModule {
> [...]
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
>      # for some reason doesn't get found automatically on Darwin
> -    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
> -  ]
> -  # Conditional is required to prevent infinite recursion during a cross build
> -  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> -    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
> +    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildHost.python3}"

Does this not get detected if you put it in `nativeBuildInputs`? And if it doesn't get detected could you write 
```suggestion
    "-DPython_EXECUTABLE=python3"
```
with it in `nativeBuildInputs`?

Though I guess how you have it here is most explicit.
