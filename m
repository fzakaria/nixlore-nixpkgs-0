From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:32:59 +0000
Message-ID: <517456.rc4644997129@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4644997129
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-core/package.nix b/pkgs/by-name/am/ament-cmake-core/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ps.catkin-pkg
> +    ps.setuptools
> +  ]);
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ament-cmake-core";
> +  version = "2.9.3";

How does `ament-cmake-core` actually use python? If it's shelling out, it might be better for it to use python's [C API](https://docs.python.org/3/c-api/). Although I don't know what the standard mechanism is in nixpkgs for then adding dependencies to that. I suppose it'd be a `makeWrapper` adding them to the module search path?
