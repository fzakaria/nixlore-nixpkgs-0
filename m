From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: split outputs
Date: Sun, 11 Jan 2026 20:08:26 +0000
Message-ID: <479123.rc2680191738@nixpkgs.nixlore.dev>
In-Reply-To: <479123.patch.5b9509bf00b4@nixpkgs.nixlore.dev>
References: <479123@nixpkgs.nixlore.dev> <479123.patch.5b9509bf00b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479123#discussion_r2680191738
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
> @@ -64,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Fix up cmake targets for split outputs
> +  # FIXME: this should probably be a global hook somehow...
> +  postInstall = ''
> +    substituteInPlace $out/lib/cmake/libphonenumber/libphonenumber-targets.cmake \
> +      --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES "'$dev'/include"'
> +  '';
> +

A more principled patch would be
```suggestion
  postPatch = ''
    substituteInPlace cpp/CMakeLists.txt \
      --replace-fail 'INSTALL_INTERFACE:include' \
                     'INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDEDIR}'
  '';
```
