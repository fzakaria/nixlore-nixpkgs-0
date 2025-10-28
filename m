From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 23:56:21 +0000
Message-ID: <456329.rc2471382762@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2471382762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -75,40 +84,47 @@ buildPythonPackage {
> [...]
> +          ''}
> +        }
> +        fixRunPath $out/${python.sitePackages}/paddle/base/libpaddle.so
> +        fixRunPath $out/${python.sitePackages}/paddle/libs/lib*.so
> +      ''
> +    )
> +    + ''
> +      substituteInPlace $out/bin/paddle \

Can this be moved to postPatch?
