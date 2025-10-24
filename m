From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiotarfile: 0.5.1 -> 0.5.2
Date: Fri, 24 Oct 2025 17:19:25 +0000
Message-ID: <455298.rc2461352729@nixpkgs.nixlore.dev>
In-Reply-To: <455298.patch.e347feb14fdf@nixpkgs.nixlore.dev>
References: <455298@nixpkgs.nixlore.dev> <455298.patch.e347feb14fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455298#discussion_r2461352729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
> @@ -17,16 +19,29 @@ buildPythonPackage rec {
> [...]
> +      tag = "v${version}";
> +      hash = "sha256-DslG+XxIYb04I3B7m0fmRmE3hFCczF039QhSVdHGPL8=";
> +    };
> +
> +    patches = [
> +      (fetchpatch {
> +        name = "CVE-2025-62518.patch";
> +        url = "https://github.com/rhelmot/aiotarfile/commit/a4e31edf05b6eaf80c8c99c6d91f8135d3ff6390.patch?full_index=1";

```suggestion
        url = "https://github.com/rhelmot/aiotarfile/commit/a4e31edf05b6eaf80c8c99c6d91f8135d3ff6390.patch";
```
only needed for `fetchpatch2`
