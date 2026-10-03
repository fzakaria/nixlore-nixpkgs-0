From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Sat, 03 Oct 2026 21:15:44 +0000
Message-ID: <564686.rc4174890869@nixpkgs.nixlore.dev>
In-Reply-To: <564686.patch.099118770e67@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev> <564686.patch.099118770e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686#discussion_r4174890869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -39,6 +39,12 @@ let
> [...]
>    unsupported = throw "Unsupported system";
>    version = "2.13.0";
> +  # cuda-bindings arrives from the python package set, where it is bound to the
> +  # default cudaPackages, so overriding this package's cudaPackages alone left
> +  # it behind and the version check below stayed unsatisfiable, even though it
> +  # tells the user to do exactly that. Derive it from the cudaPackages actually
> +  # passed in instead; with the default cudaPackages this is the same package.
> +  cudaBindings = cuda-bindings.override { inherit cudaPackages; };

```suggestion
  cuda-bindings' = cuda-bindings.override { inherit cudaPackages; };
```
