From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rawpy: 0.26.1 -> 0.27.0
Date: Tue, 19 May 2026 22:38:42 +0000
Message-ID: <521586.rc3270080562@nixpkgs.nixlore.dev>
In-Reply-To: <521586.rc3262476391@nixpkgs.nixlore.dev>
References: <521586@nixpkgs.nixlore.dev> <521586.rc3262476391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521586#discussion_r3270080562
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
> @@ -56,6 +56,11 @@ buildPythonPackage (finalAttrs: {
>      RAWPY_USE_SYSTEM_LIBRAW = 1;
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"cmake",' ""
> +  '';
> +

> If we add `cmake` to `build-system` instead, it takes over the configurePhase and fails with `CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt`. We can prevent this with `dontUseCmakeConfigure = true`. At that point `cmake` doesn't do anything.

This part is expected, and indeed, the right fix is to couple it with `dontUseCmakeConfigure`.

What is suprising to me though is that the package builds/installs correctly without `cmake` at all.
