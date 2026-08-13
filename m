From: "Airzh1124" <Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flashinfer-python: rename from flashinfer
Date: Thu, 13 Aug 2026 13:48:02 +0000
Message-ID: <552305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552305
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flashinfer` installs its Python distribution metadata under the name `flashinfer-python`, while the derivation used `pname = "flashinfer"`. As a result, `pythonMetadataCheckPhase` queried `importlib.metadata.version("flashinfer")` and failed with `PackageNotFoundError`.

Rename the package attribute and directory to `flashinfer-python` to match the upstream distribution name. Keep `flashinfer` as a warning alias for compatibility, and update the `vllm` and CUDA release-set references.

The Python module remains importable as `flashinfer`.

## Verification

Ran:

```console
nixpkgs-review --extra-nixpkgs-config "{ allowUnfree = true; cudaSupport = true; }" --package python313Packages.flashinfer-python --package python314Packages.flashinfer-python
```

Both packages built successfully on `x86_64-linux` and passed `pythonMetadataCheckPhase`.

Also verified that the deprecated `flashinfer` alias resolves to the same derivation, the CUDA-enabled `vllm` derivation uses `flashinfer-python`, and the `release-cuda.nix` attribute evaluates successfully.

## Automation disclosure

Codex (GPT-5) assisted with diagnosis, patch preparation, validation, and this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552305
base-commit: 75f1c19a5729c358c826f6c2874525f057489505
