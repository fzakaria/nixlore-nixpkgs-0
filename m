From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Mon, 08 Dec 2025 18:03:27 +0000
Message-ID: <456511.rc2599599420@nixpkgs.nixlore.dev>
In-Reply-To: <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2599599420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  dependencies = [
> +    pyobjc-core
> +    pyobjc-framework-Cocoa
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-I${darwin.libffi.dev}/include"

```suggestion
    "-I${lib.getDev darwin.libffi}/include"
```
