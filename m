From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 04:45:41 +0000
Message-ID: <450547.rc2418486536@nixpkgs.nixlore.dev>
In-Reply-To: <450547.rc2418484435@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.rc2418484435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2418486536
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
> @@ -70,22 +73,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      install -D ${launcher} $out/bin/fallout2-ce
>      substituteInPlace $out/bin/fallout2-ce --subst-var out
> +  '';
>  
> -    runHook postInstall
> +  postInstallDarwin = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications/Fallout2-CE
> +    cp -r "Fallout II Community Edition.app" "$out/Applications/Fallout2-CE/Fallout II Community Edition.app"

I tried that first, but the CMake file uses `II`:
https://github.com/alexbatalov/fallout2-ce/blob/main/CMakeLists.txt, line 345
