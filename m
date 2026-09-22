From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:38:28 +0000
Message-ID: <505237.rc4068487907@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068487907
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    pkg-config
> +    qt6.wrapQtAppsHook
> +    protobuf
> +  ];
> +
> +  # Nix sets CMAKE_INSTALL_LIBDIR to an absolute store path, which produces
> +  # broken doubled paths in getPluginInstallDir().  Force it to be relative.
> +  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];

```suggestion
  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
  ];
```
