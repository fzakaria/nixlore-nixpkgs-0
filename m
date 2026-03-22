From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Sun, 22 Mar 2026 20:00:12 +0000
Message-ID: <487341.rc2972004809@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.9e3f5bcc5da2@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.9e3f5bcc5da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2972004809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preBuild = ''
> +    mkdir -p pyxdia/bin
> +    cp ${xdia}/{msdia140.dll,xdia.exe} pyxdia/bin/
> +    cp ${pkgsCross.musl64.callPackage xdialdr { }}/xdialdr pyxdia/bin/

```suggestion
    ln -s ${xdia}/{msdia140.dll,xdia.exe} pyxdia/bin/
    ln -s ${pkgsCross.musl64.callPackage xdialdr { }}/xdialdr pyxdia/bin/
```
