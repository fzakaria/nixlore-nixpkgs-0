From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Fri, 05 Dec 2025 01:24:55 +0000
Message-ID: <461391.rc2591101873@nixpkgs.nixlore.dev>
In-Reply-To: <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2591101873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -26,12 +28,45 @@ buildPythonPackage rec {
> [...]
> +    # Patch Ion-C version detection.
> +    # Parameters based on commit pointed from ion-python-0.13.0.
> +    #  10 commits from tag matching version in project file
> +    #  4 first hex digits of hash
> +    # https://github.com/amazon-ion/ion-c/compare/v1.1.2...6d4de4150fe162dde3fad55cefee8d3ec64fb974
> +    substituteInPlace ion-c/cmake/VersionHeader.cmake \
> +      --replace-warn 'set(IONC_FULL_VERSION "''${CMAKE_PROJECT_VERSION}")' \
> +                     'set(IONC_FULL_VERSION "v1.1.2-10-g6d4d")'

How do we make sure this is updated whenever the submodule is updated?
