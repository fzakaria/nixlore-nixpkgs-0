From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.9.1 -> 6.0.2
Date: Wed, 20 May 2026 22:20:58 +0000
Message-ID: <522198.rc3277527535@nixpkgs.nixlore.dev>
In-Reply-To: <522198.patch.11518ef82bf5@nixpkgs.nixlore.dev>
References: <522198@nixpkgs.nixlore.dev> <522198.patch.11518ef82bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522198#discussion_r3277527535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix
> @@ -12,7 +12,9 @@ buildPythonPackage rec {
>  
>    inherit (xrootd) version src;
>  
> -  sourceRoot = "${src.name}/bindings/python";
> +  sourceRoot = "${src.name}/python";
> +
> +  env.CMAKE_ARGS = "-DXRootD_INCLUDE_DIR=${xrootd.dev}/include/xrootd;${src}/src";

```suggestion
  env.CMAKE_ARGS = lib.toString [
    (lib.cmakeFeature "XRootD_INCLUDE_DIR" "${lib.getDev xrootd}/include/xrootd;${src}/src")
  ];
```
nit
