From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 07 Oct 2025 00:44:43 +0000
Message-ID: <445672.rc2409045046@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373766345@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373766345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2409045046
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -277,6 +280,50 @@ let
>      END { print "" }
>    '';
>  
> +  hostTH = {
> +    enable =
> +      isCross
> +      && (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)

Well, `pkgsCross.ucrt64` executables [build fine](https://github.com/NixOS/nixpkgs/pull/449004) but wine-based TH will need more work so keeping as is for now.
