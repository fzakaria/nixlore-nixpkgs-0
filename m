From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Mon, 23 Feb 2026 16:14:41 +0000
Message-ID: <489829.rc2841740086@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2838606472@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2838606472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2841740086
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,282 @@
> [...]
> +      cuda_cudart
> +      nccl
> +    ]
> +  );
> +
> +  propagatedBuildInputs = lib.optionals pythonSupport [
> +    python3Packages.numpy
> +  ];

Following the openvino pattern:
- Removed propagatedBuildInputs from the C++ package entirely
- Created pkgs/development/python-modules/sherpa-onnx/default.nix — a thin buildPythonPackage wrapper that consumes the python output and has numpy in dependencies
- Updated python-packages.nix to use callPackage on the new wrapper instead of using toPythonModule on the C++ package
