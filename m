From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:54:59 +0000
Message-ID: <433247.rc2272004722@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272004722
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trianglesolver/default.nix b/pkgs/development/python-modules/trianglesolver/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  checkPhase = ''
> +    python -c 'import trianglesolver; trianglesolver.run_lots_of_tests()'
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    python -c 'import trianglesolver; trianglesolver.run_lots_of_tests()'

    runHook postCheck
  '';
```
