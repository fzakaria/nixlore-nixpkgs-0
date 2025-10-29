From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Wed, 29 Oct 2025 00:06:38 +0000
Message-ID: <456511.rc2471399516@nixpkgs.nixlore.dev>
In-Reply-To: <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2471399516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pyobjc-core,
> +  pyobjc-framework-Cocoa,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyobjc-framework-CoreBluetooth";
> +  version = "11.1";

Should we just do
```suggestion
  inherit (pyobjc-core) version src;
  patches = pyobjc-core.patches or [ ];
```
?
