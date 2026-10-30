From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Fri, 30 Oct 2026 12:06:45 +0000
Message-ID: <570230.rc4423421690@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4404189923@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4404189923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4423421690
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    export NPU_PLUGIN_HOME=$PWD
> +    export CONFIG=Release
> +  '';
> +
> +  cmakeFlags = [
> +    "--preset"
> +    "cid-linux"
> +    # The preset builds in ${sourceDir}/build_$env{CONFIG}; build in $PWD instead.

The hook does create `build/`, but `--preset` overrides it with the preset's `binaryDir` (`${sourceDir}/build_$env{CONFIG}`), so configure ends up in `openvino/build_Release` while the build phase still runs ninja in `build/`. Without `-B .`:

```
-- Build files have been written to: /build/source/openvino/build_Release
Running phase: buildPhase
build flags: -j24 openvino_intel_npu_compiler openvino_intel_npu_compiler_loader openvino_intel_npu_vm_runtime
ninja: error: loading 'build.ninja': No such file or directory
```

I've reworded the comment above `-B` to say this.
