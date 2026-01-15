From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: 0.11.0 -> 0.12.0
Date: Thu, 15 Jan 2026 10:37:37 +0000
Message-ID: <479427.c3754096498@nixpkgs.nixlore.dev>
In-Reply-To: <479427@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427#issuecomment-3754096498
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Improvements to test deps:
> 
> ```diff
> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> index 1eb3c07175eb..d8470f4823e1 100644
> --- a/pkgs/development/python-modules/tinygrad/default.nix
> +++ b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -17,7 +17,6 @@
>    setuptools,
>  
>    # optional-dependencies
> -  llvmlite,
>    triton,
>    unicorn,
>  
> @@ -25,24 +24,28 @@
>    pytestCheckHook,
>    writableTmpDirAsHomeHook,
>    blobfile,
> +  boto3,
>    bottle,
>    capstone,
>    clang,
>    ggml-python,
> -  hexdump,
>    hypothesis,
> -  jax,
> +  influxdb3-python,
>    librosa,
> -  ml-dtypes,
>    networkx,
> +  nibabel,
>    numpy,
>    onnx,
>    onnxruntime,
>    openai,
> +  opencv4,
> +  pandas,
>    pillow,
> +  pycocotools,
>    pytest-xdist,
>    safetensors,
>    sentencepiece,
> +  tabulate,
>    tiktoken,
>    torch,
>    tqdm,
> @@ -118,9 +121,41 @@ buildPythonPackage (finalAttrs: {
>    build-system = [ setuptools ];
>  
>    optional-dependencies = {
> -    llvm = [ llvmlite ];
>      arm = [ unicorn ];
>      triton = [ triton ];
> +    testing_minimal = [
> +      numpy
> +      torch
> +      pytest-xdist
> +      hypothesis
> +      z3-solver
> +    ];
> +    testing_unit = finalAttrs.passthru.optional-dependencies.testing_minimal ++ [
> +      tqdm
> +      safetensors
> +      tabulate
> +      openai
> +      ggml-python
> +    ];
> +    testing = finalAttrs.passthru.optional-dependencies.testing_unit ++ [
> +      pillow
> +      onnx
> +      onnxruntime
> +      opencv4
> +      transformers
> +      sentencepiece
> +      tiktoken
> +      blobfile
> +      librosa
> +      networkx
> +      nibabel
> +      bottle
> +      capstone
> +      pycocotools
> +      boto3
> +      pandas
> +      influxdb3-python
> +    ];
>    };
>  
>    pythonImportsCheck = [
> @@ -135,32 +170,9 @@ buildPythonPackage (finalAttrs: {
>      pytestCheckHook
>      writableTmpDirAsHomeHook
>  
> -    blobfile
> -    bottle
> -    capstone
>      clang
> -    ggml-python
> -    hexdump
> -    hypothesis
> -    jax
> -    librosa
> -    ml-dtypes
> -    networkx
> -    numpy
> -    onnx
> -    onnxruntime
> -    openai
> -    pillow
> -    pytest-xdist
> -    safetensors
> -    sentencepiece
> -    tiktoken
> -    torch
> -    tqdm
> -    transformers
> -    z3-solver
>    ]
> -  ++ networkx.optional-dependencies.extra;
> +  ++ finalAttrs.passthru.optional-dependencies.testing;
>  
>    disabledTests = [
>      # RuntimeError: Attempting to relocate against an undefined symbol 'fmaxf'
> ```

Thanks, done!
