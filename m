From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Sun, 22 Feb 2026 22:45:13 +0000
Message-ID: <489829.rc2838606472@nixpkgs.nixlore.dev>
In-Reply-To: <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2838606472
X-GitHub-Login: mweinelt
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

Ideally this wouldn't be a mixed cpp/python package and instead a cpp package that has a python output that can be consumed by the python package. See e.g. openvino for this path.

Or, if the build actually produces a wheel you could follow what onnxruntime does.
