From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 22:23:19 +0000
Message-ID: <470777.rc2621059243@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620865160@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620865160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2621059243
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pomegranate";
> -  version = "1.1.2";
> +  version = "1.1.0";
>    pyproject = true;

Strangely it looks like it based on eval of the src attribute-- I think they maybe tagged wrong and then retagged?

For example if I change the hash slightly:

```
✦2 ❯ nix-build --expr '
       let
         pkgs = import /home/jrestivo/dev/nixpkgs4 {};
       in pkgs.python312Packages.pomegranate.src

       ' --substituters ""
this derivation will be built:
  /nix/store/26z1x4s72zhgnsmv7b7i62cjnra50ayi-source.drv
building '/nix/store/26z1x4s72zhgnsmv7b7i62cjnra50ayi-source.drv'...
structuredAttrs is enabled

trying https://github.com/jmschrei/pomegranate/archive/refs/tags/v1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 21867k   0 21867k   0     0  5287k     0  --:--:--  0:00:04 --:--:--  6392k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/26z1x4s72zhgnsmv7b7i62cjnra50ayi-source.drv':
         specified: sha256-e2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=
            got:    sha256-p2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=
```
