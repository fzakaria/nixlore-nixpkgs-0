From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: init at 0.6.2
Date: Mon, 20 Oct 2025 05:58:25 +0000
Message-ID: <452790.c3420677179@nixpkgs.nixlore.dev>
In-Reply-To: <452790@nixpkgs.nixlore.dev>
References: <452790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452790#issuecomment-3420677179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a patch that successfully built the package for me:
> 
> ```diff
> diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
> index 2a4aeda671e5..e20927b0c636 100644
> --- a/pkgs/by-name/mi/miro/package.nix
> +++ b/pkgs/by-name/mi/miro/package.nix
> @@ -4,8 +4,11 @@
>    fetchFromGitHub,
>    versionCheckHook,
>    nix-update-script,
> -  pkg-config,
>    fontconfig,
> +  libglvnd,
> +  libxkbcommon,
> +  pkg-config,
> +  wayland,
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
> @@ -21,12 +24,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-VP2RUKTQM2AkXY/KgN0tjWXF7SQ24geAvxEQJitH23I=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> -
> -  buildInputs = [ fontconfig ];
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    libglvnd
> +    libxkbcommon
> +    wayland
> +  ];
> +
> +  RUSTFLAGS = map (a: "-C link-arg=${a}") [
> +    "-Wl,--push-state,--no-as-needed"
> +    "-lEGL"
> +    "-lwayland-client"
> +    "-lxkbcommon"
> +    "-Wl,--pop-state"
> +  ];
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-V";
>  
>    passthru.updateScript = nix-update-script { };
>  
> @@ -35,6 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/vincent-uden/miro";
>      license = lib.licenses.agpl3Only;
>      maintainers = with lib.maintainers; [ yiyu ];
> -    mainProgram = "miro";
> +    mainProgram = "miro-pdf";
>    };
>  })
> ```
> 
> I learned about the necessary `RUSTFLAGS` from other iced-rs/cosmic packages in nixpkgs.

Thanks for the patch!  Would you like to be added as a maintainer?
