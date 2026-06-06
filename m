From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 10:07:26 +0000
Message-ID: <528303.rc3367120126@nixpkgs.nixlore.dev>
In-Reply-To: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3367120126
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals cudaSupport [
> +    cudaPackages.cuda_cudart
> +    cudaPackages.cuda_nvrtc # nvrtc.h
> +  ];
> +
> +  dependencies = [

```suggestion
  pythonRemoveDeps = [
    "patchelf"
    "z3-solver"
  ];
  dependencies = [
```
Also add a comment justifying that.
