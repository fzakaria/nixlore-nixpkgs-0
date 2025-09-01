From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.rocm-core: fix find_package(rocm-core)
Date: Mon, 01 Sep 2025 18:57:27 +0000
Message-ID: <438685.rc2314472269@nixpkgs.nixlore.dev>
In-Reply-To: <438685.rc2314462805@nixpkgs.nixlore.dev>
References: <438685@nixpkgs.nixlore.dev> <438685.rc2314462805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438685#discussion_r2314472269
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-core/default.nix b/pkgs/development/rocm-modules/6/rocm-core/default.nix
> @@ -18,23 +26,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  doInstallCheck = true;
> +  preInstallCheck =
> +    # Test that the CMake config file can be included and sets expected vars
> +    ''
> +      mkdir test_project
> +      cd test_project

Applied
