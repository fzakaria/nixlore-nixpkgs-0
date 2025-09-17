From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 17 Sep 2025 18:31:05 +0000
Message-ID: <443747.rc2356385683@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2356385683
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +  '';
> +
> +  configureFlags = [
> +    "--gopherroot=${placeholder "out"}/share/gophernicus/gopher"
> +    "--systemd=${placeholder "out"}/lib/systemd/system"

The `--systemd` and `--listener=systemd` flags should only be set on Linux. On aarch64-darwin, the build output fails with this message:
```
configure flags: --prefix=/nix/store/c2k43n1nhj19x0sk18574kz0c1rcp2w1-gophernicus-3.1.1 --gopherroot=/nix/store/c2k43n1nhj19x0sk18574kz0c1rcp2w1-gophernicus-3.1.1/share/gophernicus/gopher --systemd=/nix/store/c2k43n1nhj19x0sk18574kz0c1rcp2w1-gophernicus-3.1.1/lib/systemd/system --sysconfig=/nix/store/c2k43n1nhj19x0sk18574kz0c1rcp2w1-gophernicus-3.1.1/etc/default --default=/nix/store/c2k43n1nhj19x0sk18574kz0c1rcp2w1-gophernicus-3.1.1/etc/default --listener=systemd
checking for working compiler... clang
checking for uname... /nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/uname
checking for OS... mac
checking for install... /nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install
checking for listener... systemd listener only valid with linux
```
