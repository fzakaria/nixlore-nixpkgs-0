From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 0.9.5 -> 11.1.1
Date: Fri, 07 Nov 2025 18:14:36 +0000
Message-ID: <457213.rc2504881444@nixpkgs.nixlore.dev>
In-Reply-To: <457213.patch.4557f56daf79@nixpkgs.nixlore.dev>
References: <457213@nixpkgs.nixlore.dev> <457213.patch.4557f56daf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457213#discussion_r2504881444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -27,12 +31,25 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_LIBDWARF=ON"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace libraries/cpptrace-lib.cmake \
> +      --replace '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}"' '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}" "-DCPPTRACE_FIND_LIBDWARF_WITH_PKGCONFIG=ON"'

```suggestion
      --replace-fail '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}"' '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}" "-DCPPTRACE_FIND_LIBDWARF_WITH_PKGCONFIG=ON"'
```
