From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes: 0.54.4 -> 0.55.0
Date: Sat, 28 Feb 2026 08:55:56 +0000
Message-ID: <494827.c3976699858@nixpkgs.nixlore.dev>
In-Reply-To: <494827@nixpkgs.nixlore.dev>
References: <494827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494827#issuecomment-3976699858
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative fix:
> 
> ```diff
> diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
> index bbc1eef9d413..71ed450c421e 100644
> --- a/pkgs/development/python-modules/qcodes/default.nix
> +++ b/pkgs/development/python-modules/qcodes/default.nix
> @@ -1,7 +1,6 @@
>  {
>    lib,
>    buildPythonPackage,
> -  pythonAtLeast,
>    fetchFromGitHub,
>  
>    # build-system
> @@ -63,11 +62,6 @@ buildPythonPackage (finalAttrs: {
>    version = "0.55.0";
>    pyproject = true;
>  
> -  # Triggers the following exception in opentelemetry
> -  # DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16;
> -  # use inspect.iscoroutinefunction() instead
> -  disabled = pythonAtLeast "3.14";
> -
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "Qcodes";
> @@ -79,7 +73,10 @@ buildPythonPackage (finalAttrs: {
>      substituteInPlace pyproject.toml \
>        --replace-fail \
>          'default-version = "0.54.0dev+Unknown"' \
> -        'default-version = "${finalAttrs.version}"'
> +        'default-version = "${finalAttrs.version}"' \
> +      --replace-fail \
> +        "'ignore:Model_336 is deprecated:qcodes.utils.deprecate.QCoDeSDeprecationWarning'," \
> +        ""
>    '';
>  
>    build-system = [
> @@ -178,6 +175,8 @@ buildPythonPackage (finalAttrs: {
>      "tests/dataset/measurement/test_load_legacy_data.py"
>      # TypeError
>      "tests/dataset/test_dataset_basic.py"
> +    # qcodes.utils.deprecate.QCoDeSDeprecationWarning: Model_336 is deprecated
> +    "tests/drivers/test_lakeshore_336_legacy.py"
>    ];
>  
>    disabledTestMarks = [
> ```

Nice! Done.
