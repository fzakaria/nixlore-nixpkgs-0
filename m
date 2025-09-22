From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 16:55:01 +0000
Message-ID: <441728.rc2369422576@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368587717@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368587717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2369422576
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
> [...]
> +      let
> +        cudaPackages312 = cudaPackages.overrideScope (
> +          final: prev: {
> +            python3Packages = python.pkgs;
> +          }
> +        );
> +      in
> +      cudaPackages312.writeGpuTestPython

Yeah I already noticed...

```suggestion
      # FIXME: Replace python3.pkgs with python3Packages once possible, as to unbeak splicing.
      # Cf. https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-3319287038
      cudaPackages.writeGpuTestPython.override { python3Packages = python3.pkgs; }
```
