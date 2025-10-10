From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 07:09:16 +0000
Message-ID: <450547.rc2418717570@nixpkgs.nixlore.dev>
In-Reply-To: <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2418717570
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -66,22 +69,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "add_subdirectory(\"third_party/sdl2\")" "find_package(SDL2 REQUIRED)"
>    '';
>  
>    installPhase = ''
>      runHook preInstall
>  
> +    runHook postInstallLinux
> +    runHook postInstallDarwin

It looks like `postInstallLinux` and `postInstallDarwin` are doing what an install phase should do, and we also lose the ability to override `postInstall`. Why not just put the logic in `installPhase`?
