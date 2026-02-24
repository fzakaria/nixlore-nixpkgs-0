From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 09:06:37 +0000
Message-ID: <489829.rc2845490557@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841906254@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841906254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2845490557
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  ]
> +  ++ lib.optionals pythonSupport (
> +    with python3Packages;
> +    [
> +      python
> +      pybind11
> +      numpy
> +    ]

`pybind11` is redundant here.
`numpy` can be moved to `nativeCheckInputs`.
`python` has to stay if there are no other python dependencies specified in `nativeBuildInputs`
