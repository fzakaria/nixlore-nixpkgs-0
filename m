From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix missing python3Packages with those that live on pypi
Date: Tue, 16 Dec 2025 03:44:36 +0000
Message-ID: <471179.rc2621646825@nixpkgs.nixlore.dev>
In-Reply-To: <471179.patch.4ad6f074d0ce@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev> <471179.patch.4ad6f074d0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179#discussion_r2621646825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
> @@ -30,20 +29,10 @@ buildPythonPackage rec {
> [...]
> -  disabledTests = [
> -    # network tests
> -    "testOrdersPatchTest"
> -    "testOrdersCreateTest"
> -    "testOrderGetRequestTest"
> -  ];
> +  # test_harness.py is missing
> +  doInstallCheck = false;

```suggestion
  doCheck = false;
```
