From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 11:31:01 +0000
Message-ID: <498040.c5178389033@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5178389033
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vllm` and `pkgsRocm.vllm` build. But `python313Packages.vllm` does not. IDK if that is something we need to support, maybe it is easy to fix? Or maybe we can just mark as broken?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498040 --checkout commit`
Commit: `998b78d15a78be2a8675fb97b0db80d4bc2186c6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :white_check_mark: 3 packages built:

- python313Packages.model-hosting-container-standards
- python314Packages.model-hosting-container-standards
- vllm

---

python313Packages.vllm
<pre>checking for references to /build/ in /nix/store/04jawv8kwh77p61y3rphm7la4jjwhpai-python3.13-vllm-0.24.0-dist...
patching script interpreter paths in /nix/store/04jawv8kwh77p61y3rphm7la4jjwhpai-python3.13-vllm-0.24.0-dist
Rewriting #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13 to #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14
wrapping `/nix/store/9bibj7wv6lblyi3bfwxi7z31dqj398db-python3.13-vllm-0.24.0/bin/vllm&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: vllm
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;vllm&#x27; derivation has version &#x27;0.24.0&#x27; but .dist-info/METADATA specifies version &#x27;0.24.0+cpu&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
