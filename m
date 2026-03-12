From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: swap to CMake build to resolve duplicate symbols on aarch64
Date: Thu, 12 Mar 2026 16:08:52 +0000
Message-ID: <499299.rc2925748548@nixpkgs.nixlore.dev>
In-Reply-To: <499299.patch.a3569ecabd4e@nixpkgs.nixlore.dev>
References: <499299@nixpkgs.nixlore.dev> <499299.patch.a3569ecabd4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499299#discussion_r2925748548
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -195,7 +182,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-YBR81GOLnTsc0g1SZL+j31/OFucJrBRFqtOTV8lcy8U=";
>    };
>  
> -  ${if singleThreaded then "patches" else null} = [
> +  patches = [
> +    # Fix broken cmake config file path when CMAKE_INSTALL_INCLUDEDIR is an absolute path
> +    # FIXME UPSTREAM PR
> +    ./fix-cmake-includedir.patch

love when CMakeFiles put in extra lines to specifically break what already worked in stock GNUInstallDirs :sob: 

- [ ] upstream
