From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Fri, 31 Jul 2026 00:09:49 +0000
Message-ID: <546761.rc3687107952@nixpkgs.nixlore.dev>
In-Reply-To: <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3687107952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +
> +  # This filter references the coverage module directly; drop it instead
> +  # of pulling in coverage/pytest-cov as a dependency.
> +  postPatch = ''
> +    substituteInPlace pytest.ini \
> +      --replace-fail "	ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning
> +" ""

```suggestion
      --replace-fail "	ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning" ""
```
