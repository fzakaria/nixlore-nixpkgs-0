From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 18:55:54 +0000
Message-ID: <461391.rc2596518579@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591101873@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596518579
X-GitHub-Login: ony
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

Note that enabling `leaveDotGit` will allow to get rid of that version injection into `ion-c/cmake/VersionHeader.cmake`.
And per [search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22leaveDotGit%20%3D%20true%22&type=code) seems like there are already some packages relying on it.
