From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:45:05 +0000
Message-ID: <505237.rc4068512928@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.458c4cf6dca1@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.458c4cf6dca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068512928
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-rendering/package.nix b/pkgs/by-name/gz/gz-rendering/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  cmakeFlags = [
> +    # Upstream CMake uses CMAKE_INSTALL_PREFIX/${CMAKE_INSTALL_LIBDIR} to build
> +    # the compiled-in plugin search path.  Nix sets CMAKE_INSTALL_LIBDIR to an
> +    # absolute store path, producing a doubled prefix.  Force it to be relative.
> +    "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];

Again, upstream bug that should be reported & fixed upstream.


```suggestion
  cmakeFlags = [
    # Upstream CMake uses CMAKE_INSTALL_PREFIX/${CMAKE_INSTALL_LIBDIR} to build
    # the compiled-in plugin search path.  Nix sets CMAKE_INSTALL_LIBDIR to an
    # absolute store path, producing a doubled prefix.  Force it to be relative.
    (lib.cmakeFeature "CMAKE_INSTALL_LIBEXECDIR" "libexec")
    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
  ];
```
