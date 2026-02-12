From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Thu, 12 Feb 2026 14:56:24 +0000
Message-ID: <484447.rc2799362802@nixpkgs.nixlore.dev>
In-Reply-To: <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2799362802
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cmake -S ../.. -B ../../cmake-build -G Ninja \
> +      -DCMAKE_BUILD_TYPE=Release \
> +      -DBUILD_PYTHON=TRUE \
> +      -DBUILD_SHELL=FALSE
> +    cmake --build ../../cmake-build
> +  '';
> +
> +  doCheck = false;

If only some tests work use `disabledTests` and `disabledTestPaths` like in https://github.com/NixOS/nixpkgs/pull/489527/changes
About the test failures I can't really help you with it sorry. But I think the `writableTmpDirAsHomeHook` might help you : https://nixos.org/manual/nixpkgs/stable/#common-issues

It's better to have some tests than to not have any at all. 
Ping me once you are done and I'll ping a commiter to see what he thinks of this.
