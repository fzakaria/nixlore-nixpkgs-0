From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ONNX Runtime does not use patched Abseil
Date: Wed, 03 Jun 2026 04:24:17 +0000
Message-ID: <527402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527402
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onnxruntime` [patches Abseil with CMake](https://github.com/microsoft/onnxruntime/blob/v1.26.0/cmake/external/abseil-cpp.cmake#L19-L41) to fix CUDA-related compilation warnings.

Unfortunately, it does not look like this patch is getting applied in the Nix derivation - possibly because it sets `FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP`?

This patch should be included in the derivation, possibly by using something like the following instead of `abseil-cpp_202508.src` directly.

```nix
applyPatches {
  inherit (abseil-cpp_202508) src;
  patches = [
    (finalAttrs.src + "/cmake/patches/abseil/absl_cuda_warnings.patch")
  ];
}
```

CC @puffnfresh @ck3d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527402
