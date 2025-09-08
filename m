From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: build Projucer and add projucerHook
Date: Mon, 08 Sep 2025 12:48:08 +0000
Message-ID: <438027.rc2330145724@nixpkgs.nixlore.dev>
In-Reply-To: <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
References: <438027@nixpkgs.nixlore.dev> <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438027#discussion_r2330145724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -81,6 +93,26 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [ fontconfig ];
>  
> +  cmakeFlags = [ "-DJUCE_BUILD_EXTRAS=ON" ];
> +
> +  postInstall = ''
> +    cp extras/Projucer/Projucer_artefacts/Release/Projucer $out/bin/Projucer

We should probably add a symlink to projucer so that like most linux tools are only lowercased.
