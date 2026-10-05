From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 19:34:47 +0000
Message-ID: <570230.rc4187957202@nixpkgs.nixlore.dev>
In-Reply-To: <570230.r5419542171@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.r5419542171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4187957202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -24,7 +24,15 @@ in
> [...]
>        graphics = {
>          enable = true;
> -        extraPackages = [ pkgs.intel-npu-driver ];
> +        # The OpenVINO NPU plugin dlopens its compiler loader
> +        # (libopenvino_intel_npu_compiler_loader.so) from the directory of
> +        # libze_intel_npu.so, so the compiler goes into /run/opengl-driver/lib
> +        # next to the driver. Without it, model compilation fails and callers
> +        # silently fall back to CPU.

Can this be solved with patchelf?

```suggestion
        # The OpenVINO NPU plugin dlopens its compiler loader
        # (libopenvino_intel_npu_compiler_loader.so) from the directory of
        # libze_intel_npu.so, so the compiler goes into /run/opengl-driver/lib
        # next to the driver.
```
