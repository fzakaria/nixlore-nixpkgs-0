From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 19:00:59 +0000
Message-ID: <507754.rc3142424858@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3141866650@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3141866650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3142424858
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,260 @@
> [...]
> +        }"
> +        --prefix LD_LIBRARY_PATH : "${
> +          lib.makeLibraryPath [
> +            vulkan-loader
> +            onnxruntime
> +          ]
> +        }"
> +      )

You're right — verified locally. After `nix-build -A handy`, the binary's RPATH already contains both `${onnxruntime}/lib` and `${vulkan-loader}/lib` via auto-rpath from `buildInputs`:

```
$ patchelf --print-rpath /nix/store/...handy-0.8.2/bin/.handy-wrapped | tr ':' '\n'
...
/nix/store/...onnxruntime-1.24.4/lib
/nix/store/...vulkan-loader-1.4.341.0/lib
...
```

`onnxruntime` ends up there because the `ort` Rust crate links against `libonnxruntime.so` directly (DT_NEEDED → stdenv ld wrapper auto-rpath). `vulkan-loader` similarly because `whisper-rs`/`transcribe-rs` link to `libvulkan.so.1` at build time when the vulkan feature is enabled.

So `--prefix LD_LIBRARY_PATH` for these two is redundant. Good catch.
