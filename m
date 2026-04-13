From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 19:22:04 +0000
Message-ID: <509509.rc3075280564@nixpkgs.nixlore.dev>
In-Reply-To: <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev> <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#discussion_r3075280564
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -27,21 +30,36 @@ buildPythonApplication rec {
> [...]
>      matplotlib
>      numpy
>      opencv-python
>      pymavlink
> +    pynmeagps
>      pyserial
> -    setuptools
>      wxpython

But then we actually _do_ need setuptools in `dependencies` (in addition to `build-system`) for the version check to pass because the package imports `pkg_resources` at runtime. My bad, I missed that earlier.

```suggestion
    pynmeagps
    pyserial
    setuptools # Imports `pkg_resources` at runtime
    wxpython
```
