From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Mon, 19 Jan 2026 09:29:03 +0000
Message-ID: <481121.rc2703939750@nixpkgs.nixlore.dev>
In-Reply-To: <481121.patch.75b6cf208226@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.patch.75b6cf208226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2703939750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +        cuda_cudart # cuda_runtime.h
> +        cuda_nvcc
> +      ];
> +    };
> +    TORCH_CUDA_ARCH_LIST = "8.9+PTX;8.9"; # exl3 requires sm_80 or higher
> +  };
> +
> +  pythonImportsCheck = [ "exllamav3" ];

```suggestion
  pythonImportsCheck = [ "exllamav3" ];
  
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
Do these packages have tests? If so, please run them.

Otherwise, explicitly disable them and indicate the reason:

Example:
```nix
# No tests
doCheck = false;
```
