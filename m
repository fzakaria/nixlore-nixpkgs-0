From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:34:44 +0000
Message-ID: <453792.rc2463164030@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.e36a5b759d89@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.e36a5b759d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463164030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zope-index/default.nix b/pkgs/development/python-modules/zope-index/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "zope.index";
> +    tag = "${version}";
> +    hash = "sha256-dHapd/+pJh6qzVx9FGSMmPsGbz8NhAoPqufXm3FOuM8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools == 78.1.1" "setuptools"

```suggestion
      --replace-fail "setuptools ==" "setuptools >="
```
makes future updates easier
