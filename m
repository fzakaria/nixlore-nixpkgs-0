From: "ckoehler" <ckoehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.onnxruntime: add OpenVINO support
Date: Sun, 08 Feb 2026 03:18:25 +0000
Message-ID: <457288.c3866033335@nixpkgs.nixlore.dev>
In-Reply-To: <457288@nixpkgs.nixlore.dev>
References: <457288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457288#issuecomment-3866033335
X-GitHub-Login: ckoehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, took some Claude time to come up with an overlay to make this work for me. Here it is, but no guarantees that it'll work for you or is accurate.

```nix
final: prev: {
  # Override onnxruntime (C++) to add OpenVINO support for Intel Arc GPUs.
  # Follows the same pattern as ROCm support: add libs to buildInputs, set
  # cmake flags, and disable tests (provider shared libs aren't available
  # during the test phase — same as CUDA/ROCm).
  onnxruntime = prev.onnxruntime.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ [
      final.openvino
    ];

    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
      final.patchelf
    ];

    cmakeFlags = oldAttrs.cmakeFlags ++ [
      (final.lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
      (final.lib.cmakeFeature "OpenVINO_DIR" "${final.openvino}/runtime/cmake")
    ];

    # OpenVINO internally dlopen's frontend libs (e.g. libopenvino_onnx_frontend.so)
    # which aren't direct link dependencies of libonnxruntime_providers_openvino.so.
    # The Nix ld wrapper only sets RUNPATH for direct link deps, so we must manually
    # add openvino's lib dir to the provider's RUNPATH.
    #
    # Must use postFixup (not postInstall) because:
    # 1. fixupPhase runs patchelf --shrink-rpath which strips "unused" paths
    # 2. CMake's install step clears non-toolchain runtime paths
    # Follows the same pattern as upstream CUDA postFixup.
    # Note: onnxruntime uses __structuredAttrs so we use ''${!outputLib}
    # (bash indirect expansion) like the upstream CUDA postFixup does.
    postFixup = (oldAttrs.postFixup or "") + ''
      patchelf --add-rpath "${final.openvino}/runtime/lib/intel64" "''${!outputLib}/lib/libonnxruntime_providers_openvino.so"
    '';

    doCheck = false;
  });

  # Override the Python onnxruntime wrapper to include OpenVINO libs for auto-patchelf.
  # The C++ libonnxruntime_providers_openvino.so (bundled in the Python wheel) has
  # direct ELF dependencies on libopenvino.so etc. that autoPatchelfHook must resolve.
  # (The dlopen'd frontend libs like libopenvino_onnx_frontend.so are handled by the
  # postFixup RPATH addition on the C++ onnxruntime above.)
  pythonPackagesExtensions = (prev.pythonPackagesExtensions or []) ++ [
    (pyFinal: pyPrev: {
      onnxruntime = pyPrev.onnxruntime.overrideAttrs (oldAttrs: {
        buildInputs = (oldAttrs.buildInputs or []) ++ [
          final.openvino
        ];
      });
    })
  ];

  # Immich ML test failures caused by our OpenVINO overlay (no GPU in sandbox
  # → CPU fallback → different batch_size) are handled in modules/nixos/immich.nix
  # by setting services.immich.package with a patched machine-learning passthru.
  # Overlay-level overrides don't work because immich's passthru uses .override
  # which re-calls the package function, discarding any overrideAttrs.
}

```
