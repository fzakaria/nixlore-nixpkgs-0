From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: fix build
Date: Thu, 23 Oct 2025 13:47:07 +0000
Message-ID: <454876.rc2455204331@nixpkgs.nixlore.dev>
In-Reply-To: <454876.rc2455196336@nixpkgs.nixlore.dev>
References: <454876@nixpkgs.nixlore.dev> <454876.rc2455196336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454876#discussion_r2455204331
X-GitHub-Login: Prince213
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

Looks like the tests below follow the same pattern.  It's also documented in https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook.

I'll add a comment.
