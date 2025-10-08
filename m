From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin: fix cuda routines that require jit
Date: Wed, 08 Oct 2025 07:58:12 +0000
Message-ID: <449662.rc2412937588@nixpkgs.nixlore.dev>
In-Reply-To: <449662.patch.98ad6ca1174a@nixpkgs.nixlore.dev>
References: <449662@nixpkgs.nixlore.dev> <449662.patch.98ad6ca1174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449662#discussion_r2412937588
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -204,6 +204,12 @@ buildPythonPackage rec {
> [...]
>          done
> +
> +        ${lib.optionalString cudaSupport ''
> +          # Symlink nvcc besides TensorFlow so that routines that require JIT can work
> +          # properly.
> +          ln -s ${cudaPackages.cuda_nvcc} "$out/${python.sitePackages}/tensorflow/cuda"
> +        ''}
>        ''

```suggestion
       done
     ''
     # Symlink nvcc besides TensorFlow so that routines that require JIT can work properly.
     + lib.optionalString cudaSupport ''
       ln -s ${cudaPackages.cuda_nvcc} "$out/${python.sitePackages}/tensorflow/cuda"
     ''
```
This should avoid (unnecessarily) rebuilding everything when `cudaSupport` is false.
