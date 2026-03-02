From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.google-cloud-spanner: 3.58.0 -> 3.63.0
Date: Mon, 02 Mar 2026 20:02:38 +0000
Message-ID: <481551.c3986616761@nixpkgs.nixlore.dev>
In-Reply-To: <481551@nixpkgs.nixlore.dev>
References: <481551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481551#issuecomment-3986616761
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think?
>
> ```
> From c6534f9319e28ce0140f3edf8fc2d301adef2824 Mon Sep 17 00:00:00 2001
> From: Michael Daniels <mdaniels5757@gmail.com>
> Date: Sat, 28 Feb 2026 13:12:37 -0500
> Subject: [PATCH] python3Packages.opentelemetry-resourcedetector-gcp: init at
>  1.11.0a0
> 
> ---
>  .../default.nix                               | 55 +++++++++++++++++++
>  pkgs/top-level/python-packages.nix            |  4 ++
>  2 files changed, 59 insertions(+)
>  create mode 100644 pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
> 
> diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
> new file mode 100644
> index 000000000000..2041a3d62036
> --- /dev/null
> +++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
> @@ -0,0 +1,55 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +  opentelemetry-api,
> +  opentelemetry-sdk,
> +  requests,
> +  typing-extensions,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "opentelemetry-resourcedetector-gcp";
> +  version = "1.11.0a0";
> +  pyproject = true;
> +
> +  # Use PyPi instead of GitHub because the GitHub tags are inaccurate
> +  # (GitHub tags lack the alpha suffix)
> +  src = fetchPypi {
> +    pname = "opentelemetry_resourcedetector_gcp";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-kVodb9FdrKnu3T/FKw9wU3UFTy7xQOLnprTMqVpHzbE=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    opentelemetry-api
> +    opentelemetry-sdk
> +    requests
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [
> +    "opentelemetry.resourcedetector.gcp_resource_detector"
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTestPaths = [
> +    # These require a 4-year-old syrupy version
> +    "tests/test_mapping.py"
> +    "tests/test_gcp_resource_detector.py"
> +  ];
> +
> +  meta = {
> +    description = "Google Cloud resource detector for OpenTelemetry";
> +    homepage = "https://pypi.org/project/opentelemetry-resourcedetector-gcp";
> +    license = lib.licenses.asl20;
> +    maintainers = [
> +      # Your attrname here?
> +    ];
> +  };
> +})
> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> index 23bf968e1134..565305820045 100644
> --- a/pkgs/top-level/python-packages.nix
> +++ b/pkgs/top-level/python-packages.nix
> @@ -11509,6 +11509,10 @@ self: super: with self; {
> 
>    opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
> 
> +  opentelemetry-resourcedetector-gcp =
> +    callPackage ../development/python-modules/opentelemetry-resourcedetector-gcp
> +      { };
> +
>    opentelemetry-sdk = callPackage ../development/python-modules/opentelemetry-sdk { };
> 
>    opentelemetry-semantic-conventions =
> --
> 2.51.2
> ```
I like it. Will put it on my "to do" list and off my "to procrastinate on" list.
