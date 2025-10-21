From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: build Projucer and add projucerHook
Date: Tue, 21 Oct 2025 14:32:08 +0000
Message-ID: <438027.rc2448583394@nixpkgs.nixlore.dev>
In-Reply-To: <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
References: <438027@nixpkgs.nixlore.dev> <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438027#discussion_r2448583394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -81,6 +93,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    propagatedBuildInputs = [ fontconfig ];
>  
> +  cmakeFlags = [ "-DJUCE_BUILD_EXTRAS=ON" ];
> +
> +  postInstall = ''
> +    cp extras/Projucer/Projucer_artefacts/Release/Projucer $out/bin/Projucer
> +    wrapProgram $out/bin/Projucer \
> +      --prefix LD_LIBRARY_PATH : ${

Can't we use patchelf? LD_LIBRARY_PATH applies to all programs started by this one, too unless special care is taken which is often not truly what you want.
