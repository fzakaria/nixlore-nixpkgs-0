From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Sat, 03 Oct 2026 21:17:53 +0000
Message-ID: <564686.rc4174902791@nixpkgs.nixlore.dev>
In-Reply-To: <564686.patch.099118770e67@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev> <564686.patch.099118770e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686#discussion_r4174902791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -181,11 +187,12 @@ buildPythonPackage {
> [...]
>        unsupported-cuda-version = {
>          message = ''
> -          cudaPackages is too old (${cudaPackages.cudaMajorMinorVersion}).
> -          PyTorch expects cuda-bindings>=13.0.3, current is ${cuda-bindings.version}.
> +          cudaPackages is too old (${cudaPackages.cudaMajorMinorVersion}),
> +          which gives cuda-bindings ${cudaBindings.version}.
> +          PyTorch expects cuda-bindings>=13.0.3.
>            Please override cudaPackages with a more recent version.

```suggestion
          The cudaPackages used by torch-bin is too old,
          the minimum required cuda-bindings version is 13.0.3, but the current used one is ${cuda-bindings'.version}.
          Please override cudaPackages of torch-bin with a more recent version.
```
