From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmsuite: init at 0.3.0
Date: Mon, 21 Jul 2025 10:35:20 +0000
Message-ID: <426180.rc2218789996@nixpkgs.nixlore.dev>
In-Reply-To: <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev> <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180#discussion_r2218789996
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmsuite/default.nix b/pkgs/development/python-modules/dmsuite/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    numpy
> +    scipy
> +  ];
> +

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

```

If that doesn't run tests, maybe

```

  nativeCheckInputs = [ uv ];

  checkPhase = ''
    runHook preCheck

    uv run -- pytest --cov=./dmsuite --cov-report term-missing

    runHook postCheck
  '';

```
