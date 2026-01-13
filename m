From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: avoid deprecated override of pybind11
Date: Tue, 13 Jan 2026 23:12:50 +0000
Message-ID: <479764.rc2688415097@nixpkgs.nixlore.dev>
In-Reply-To: <479764.patch.4d8ab9da2b93@nixpkgs.nixlore.dev>
References: <479764@nixpkgs.nixlore.dev> <479764.patch.4d8ab9da2b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479764#discussion_r2688415097
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -330,9 +330,11 @@ let
> [...]
> -      (pybind11.overridePythonAttrs (_: {
> -        inherit stdenv;
> -      }))
> +      (pybind11.override {
> +        buildPythonPackage = buildPythonPackage.override {
> +          inherit stdenv;
> +        };
> +      })

I'd typically override the previous attr, rather than supplying another one from this scope:


```suggestion
      (pybind11.override (prev: {
        buildPythonPackage = prev.buildPythonPackage.override { inherit stdenv; };
      }))
```

In practice, they're probably the same. But it's technically possible that someone has an overlay in which `pybind11` receives a different `buildPythonPackage` to this package.
