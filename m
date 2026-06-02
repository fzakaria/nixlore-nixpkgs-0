From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 13:51:24 +0000
Message-ID: <527095.rc3341687895@nixpkgs.nixlore.dev>
In-Reply-To: <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3341687895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail lib64 lib
> +  '';
> +
> +  build-system = [
> +    setuptools
> +  ];

```suggestion
  ];
  
  nativeBuildInputs = [
    autoAddDriverRunpath
  ];
```
Otherwise, it tries to dlopen the stubs at runtime, instead of the driver-provided libs:
```
  File "/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py", line 478, in _lazy_init
    torch._C._cuda_init()
    ~~~~~~~~~~~~~~~~~~~^^
RuntimeError: Unexpected error from cudaGetDeviceCount(). Did you run some cuda functions before calling NumCudaDevices() that might have already set an error? Error 34: CUDA driver is a stub library
```
