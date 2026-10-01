From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 14:15:01 +0000
Message-ID: <569009.rc4156416532@nixpkgs.nixlore.dev>
In-Reply-To: <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev> <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009#discussion_r4156416532
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
> @@ -86,6 +93,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace "$dev"/share/pcl-*/PCLConfig.cmake \
> +      --replace-fail 'set(PCL_LIBRARY_DIRS "''${PCL_ROOT}/lib")' "set(PCL_LIBRARY_DIRS \"$out/lib\")"
> +    # The pkg-config files write includedir from prefix, which is out.
> +    substituteInPlace "$dev"/lib/pkgconfig/*.pc \
> +      --replace-fail 'includedir=''${prefix}/include' "includedir=$dev/include"
> +  '';

```suggestion
  postFixup = ''
    substituteInPlace "$dev"/share/pcl-*/PCLConfig.cmake \
      --replace-fail \
        'set(PCL_LIBRARY_DIRS "''${PCL_ROOT}/lib")' \
        "set(PCL_LIBRARY_DIRS \"$out/lib\")"
    ''
    # The pkg-config files write includedir from prefix, which is out.
    + ''
    substituteInPlace "$dev"/lib/pkgconfig/*.pc \
      --replace-fail \
        'includedir=''${prefix}/include' \
        "includedir=$dev/include"
  '';
```
