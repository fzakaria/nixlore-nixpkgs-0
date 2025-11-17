From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Mon, 17 Nov 2025 15:20:41 +0000
Message-ID: <461163.rc2534505585@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2534505585
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
> +    (lib.cmakeBool "SDLSHADERCROSS_STATIC" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_SHARED" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_SPIRVCROSS_SHARED" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_CLI" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_DXC" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_INSTALL" true)
> +  ];

`doCheck = true;` will do nothing if we don't build tests
```suggestion
    (lib.cmakeBool "SDLSHADERCROSS_INSTALL" true)
    (lib.cmakeBool "SDLSHADERCROSS_TESTS" finalAttrs.finalPackage.doCheck)
  ];
```
