From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add support for openvino execution provider
Date: Mon, 19 Jan 2026 15:13:44 +0000
Message-ID: <457745.rc2705162943@nixpkgs.nixlore.dev>
In-Reply-To: <457745.rc2704625750@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev> <457745.rc2704625750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745#discussion_r2705162943
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -174,16 +178,19 @@ stdenv.mkDerivation rec {
> [...]
> +    mv $lib/lib/python* $python/lib/
>    '';
>  
>    postFixup = ''
>      # Link to OpenCL
>      find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
>        addDriverRunpath "$lib"
>      done

Actually, these changes get overridden by the `autoPatchelfHook`...
Looking at https://github.com/NixOS/nixpkgs/blob/80cb0e25b44ade5b0985919f33dea11cab94722b/pkgs/by-name/mo/moshi/package.nix#L67-L70
We can just do the same via properly ordered `nativeBuildInputs`. I've changed to this method on my end and confirmed that both `$lib` and `$python` (which I previously forgot about) get patched:
```console
$ patchelf --print-rpath /nix/store/66c169jghaq3r8djqya3hfysyns22kjr-openvino-2025.2.1-lib/lib/libopenvino_intel_gpu_plugin.so
/run/opengl-driver/lib:/nix/store/66c169jghaq3r8djqya3hfysyns22kjr-openvino-2025.2.1-lib/lib:/nix/store/1pls4idnflrim45c7vg82wc4jflxmgrg-ocl-icd-2.3.4/lib:/nix/store/m6ayf56wqpsbhzq8ljii2k9755z21a69-onetbb-2022.3.0/lib:/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib:/nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
$ patchelf --print-rpath /nix/store/v929di61v0fn7ji4vyjgvz0bx0n6q0qi-openvino-2025.2.1-python/lib/python3.13/site-packages/openvino/frontend/onnx/py_onnx_frontend.cpython-313-x86_64-linux-gnu.so
/run/opengl-driver/lib:/nix/store/66c169jghaq3r8djqya3hfysyns22kjr-openvino-2025.2.1-lib/lib:/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib:/nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
```
