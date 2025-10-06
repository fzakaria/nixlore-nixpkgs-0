From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.locust-cloud: 1.27.0 -> 1.27.2
Date: Mon, 06 Oct 2025 01:04:51 +0000
Message-ID: <448754.rc2404765081@nixpkgs.nixlore.dev>
In-Reply-To: <448754.patch.6d084df2e3fc@nixpkgs.nixlore.dev>
References: <448754@nixpkgs.nixlore.dev> <448754.patch.6d084df2e3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448754#discussion_r2404765081
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
> @@ -40,9 +44,37 @@ buildPythonPackage rec {
> [...]
> +    export LOCUSTCLOUD_PASSWORD=dummy
> +  '';
> +
> +  disabledTests = [
> +    # AssertionError
> +    "test_recursive_imports"
> +    "test_from_import_file"
> +  ];

Thank you for adding the tests.

These two tests pass on my machine (x86_64-linux, built with Python 313 and 312). Do you have more details about the failures?
