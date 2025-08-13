From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:59:16 +0000
Message-ID: <433247.rc2272009057@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272009057
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +    postPatch = ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail "\''${VTK_INCLUDE_DIR}" \
> +        "${vtkWithoutMPI}/include/vtk" \
> +        --replace-fail "\''${CLANG_INSTALL_PREFIX}" \
> +        "${llvmPackages.libclang.lib}" \
> +        --replace-fail "add_subdirectory( \''${CMAKE_SOURCE_DIR}/OCP )" ""
> +    '';

```suggestion
    postPatch = ''
      substituteInPlace CMakeLists.txt \
        --replace-fail "\''${VTK_INCLUDE_DIR}" \
        "${lib.getDev vtkWithoutMPI}/include/vtk" \
        --replace-fail "\''${CLANG_INSTALL_PREFIX}" \
        "${lib.getLib llvmPackages.libclang}" \
        --replace-fail "add_subdirectory( \''${CMAKE_SOURCE_DIR}/OCP )" ""
    '';
```
