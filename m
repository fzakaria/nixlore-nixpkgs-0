From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensubdiv: cleanup, fix build on CUDA 13
Date: Thu, 08 Oct 2026 19:38:27 +0000
Message-ID: <571724.rc4223362923@nixpkgs.nixlore.dev>
In-Reply-To: <571724.patch.a1a2b117f5a7@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev> <571724.patch.a1a2b117f5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724#discussion_r4223362923
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -125,6 +125,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
> +  # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
> +  # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
> +  postPatch =
> +    if lib.versionOlder version "9.6" then
> +      null
> +    else

Consider optionalString
