From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-tvm-ffi: build torch-c-dlpack-ext C extension
Date: Sat, 28 Mar 2026 20:22:20 +0000
Message-ID: <504334.rc3005276647@nixpkgs.nixlore.dev>
In-Reply-To: <504334.patch.b65287f416d2@nixpkgs.nixlore.dev>
References: <504334@nixpkgs.nixlore.dev> <504334.patch.b65287f416d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504334#discussion_r3005276647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
> @@ -59,6 +64,15 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
>  
> +  # The torch_c_dlpack_ext extension requires tvm-ffi to be installed
> +  # before it can be built
> +  postInstall = ''
> +    pushd addons/torch_c_dlpack_ext
> +    ${build}/bin/pyproject-build --no-isolation --outdir dist/ --wheel
> +    ${python}/bin/python -m installer --prefix $out dist/*.whl

```suggestion
    pyproject-build --no-isolation --outdir dist/ --wheel
    python -m installer --prefix $out dist/*.whl
```

Add build to natievBuildInputs intead. python should already be there.
