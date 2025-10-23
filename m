From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: fix build
Date: Thu, 23 Oct 2025 13:44:37 +0000
Message-ID: <454876.rc2455196336@nixpkgs.nixlore.dev>
In-Reply-To: <454876.patch.3fdfbf7a4770@nixpkgs.nixlore.dev>
References: <454876@nixpkgs.nixlore.dev> <454876.patch.3fdfbf7a4770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454876#discussion_r2455196336
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -97,7 +97,10 @@ buildPythonPackage rec {
>      "tests/"
>    ];
>  
> -  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTestPaths = [
> +    "tests/api_test.py::BackendsTest::test_no_backend_warning_on_cpu_if_platform_specified"

This is not the correct syntax for skipping a test.
You can either add `"tests/api_test.py"` to `disabledTestPaths` if all tests in this file fail, or, add `test_no_backend_warning_on_cpu_if_platform_specified` to `disabledTests` to skip this very test.

Also, please add a comment above the line explaining why skipping this test is necessary.
You may also add the error message.
