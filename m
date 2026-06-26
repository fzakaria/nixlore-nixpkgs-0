From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dpcontracts: migrate to pyproject, enable __structuredAttrs
Date: Fri, 26 Jun 2026 22:28:49 +0000
Message-ID: <535264.rc3484416867@nixpkgs.nixlore.dev>
In-Reply-To: <535264.patch.e73b7d657ebd@nixpkgs.nixlore.dev>
References: <535264@nixpkgs.nixlore.dev> <535264.patch.e73b7d657ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535264#discussion_r3484416867
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
> @@ -16,6 +19,10 @@ buildPythonPackage {
> [...]
>    };
>  
> +  build-system = [
> +    setuptools
> +  ];
> +
>    # package does not have any tests
>    doCheck = false;

The packages does have tests, but they are not passing:
```
       Last 25 log lines:
       > 299     ...     return math.sqrt(x)
       > 300     >>> square_root(-1)
       > Expected:
       >     Traceback (most recent call last):
       >     PreconditionError: @require(lambda args: args.x > 0) failed
       > Got:
       >     Traceback (most recent call last):
       >       File "/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/doctest.py", line 1398, in __run
       >         exec(compile(example.source, filename, "single",
       >         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                      compileflags, True), test.globs)
       >                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >       File "<doctest README.rst[49]>", line 1, in <module>
       >         square_root(-1)
       >         ~~~~~~~~~~~^^^^
       >       File "/build/source/dpcontracts.py", line 628, in inner
       >         result = f(*args, **kwargs)
       >       File "/build/source/dpcontracts.py", line 623, in inner
       >         raise PreconditionError(description)
       >     dpcontracts.PreconditionError: @require(lambda args: args.x > 0) failed
       >
       > /build/source/README.rst:300: DocTestFailure
```
