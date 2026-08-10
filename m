From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexiv2: init at 2.16.0
Date: Mon, 10 Aug 2026 18:02:34 +0000
Message-ID: <546026.rc3752081738@nixpkgs.nixlore.dev>
In-Reply-To: <546026.patch.4c8b30e2ecdf@nixpkgs.nixlore.dev>
References: <546026@nixpkgs.nixlore.dev> <546026.patch.4c8b30e2ecdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546026#discussion_r3752081738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -s ${pkgs.exiv2.lib}/lib/libexiv2.so pyexiv2/lib/libexiv2.so
> +    pushd pyexiv2/lib
> +    g++ exiv2api.cpp -o exiv2api.so \
> +        -std=c++11 -O3 -Wall -shared -fPIC \
> +        `python -m pybind11 --includes` \
> +        -I ${pkgs.exiv2.dev}/include \
> +        -L ${pkgs.exiv2.lib}/lib \
> +        -l exiv2

```suggestion
    $CC exiv2api.cpp -o exiv2api${stdenv.hostPlatform.extensions.sharedLibrary} \
        -std=c++11 -O3 -Wall -shared -fPIC \
        $(python -m pybind11 --includes) \
        -I ${lib.getDev exiv2}/include \
        -L ${lib.getLib exiv2}/lib \
        -l exiv2
```
