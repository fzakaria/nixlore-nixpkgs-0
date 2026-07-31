From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Fri, 31 Jul 2026 00:07:46 +0000
Message-ID: <546761.rc3687100845@nixpkgs.nixlore.dev>
In-Reply-To: <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3687100845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    # Requires write access to the egg cache, unavailable in the Nix build sandbox.
> +    "test_get_cache_path"
> +    "test_resource_filename_rewrites_on_change"
> +    # Fails against current setuptools_scm: it warns when a distribution's
> +    # version is already set before it tries to infer one, which this test
> +    # doesn't expect.
> +    "test_version_resolved_from_egg_info"
> +    # Requires a real subprocess environment, unavailable in the Nix build sandbox.

It rather fails because of the lack of internet connection.
