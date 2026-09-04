From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Fri, 04 Sep 2026 20:46:08 +0000
Message-ID: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



## Things done

```
gaetan in 🌐 cuda in nixpkgs on  master [!]
❯ python -c "import jax; print(jax.devices())"
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1788556283.098583 1802767 cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1788556283.104447 1802767 cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1788556283.105113 1802767 cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
Jax plugin configuration error: Exception when calling jax_plugins.xla_cuda12.initialize()
Traceback (most recent call last):
  File "/nix/store/xl7sik3pggjslja81myqzav5p5syb5yn-python3-3.14.7-env/lib/python3.14/site-packages/jax_plugins/xla_cuda12/__init__.py", line 201, in _version_check
    version = get_version()
RuntimeError: jaxlib/cuda/versions_helpers.cc:38: operation cudaRuntimeGetVersion(&version) failed: Error loading CUDA libraries. GPU will not be used.

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/xl7sik3pggjslja81myqzav5p5syb5yn-python3-3.14.7-env/lib/python3.14/site-packages/jax/_src/xla_bridge.py", line 495, in discover_pjrt_plugins
    plugin_module.initialize()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xl7sik3pggjslja81myqzav5p5syb5yn-python3-3.14.7-env/lib/python3.14/site-packages/jax_plugins/xla_cuda12/__init__.py", line 370, in initialize
    _check_cuda_versions(raise_on_first_error = True)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xl7sik3pggjslja81myqzav5p5syb5yn-python3-3.14.7-env/lib/python3.14/site-packages/jax_plugins/xla_cuda12/__init__.py", line 233, in _check_cuda_versions
    _version_check("CUDA", cuda_versions.cuda_runtime_get_version,
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                   cuda_versions.cuda_runtime_build_version,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                   scale_for_comparison=10,
                   ^^^^^^^^^^^^^^^^^^^^^^^^
                   min_supported_version=12010)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xl7sik3pggjslja81myqzav5p5syb5yn-python3-3.14.7-env/lib/python3.14/site-packages/jax_plugins/xla_cuda12/__init__.py", line 205, in _version_check
    raise RuntimeError(err_msg) from e
RuntimeError: Unable to load CUDA. Is it installed?
An NVIDIA GPU may be present on this machine, but a CUDA-enabled jaxlib is not installed. Falling back to cpu.
[CpuDevice(id=0)]
```

- **python3Packages.jax-cuda12-pjrt: cleanup postInstall**
- **python3Packages.jax-cuda12-pjrt: use meta.problems to handle cuda compat**
- **python3Packages.jax-cuda12-pjrt: add GaetanLepage to maintainers**
- **python3Packages.jax-cuda12-pjrt: add cuda to meta.teams**
- **python3Packages.jax-cuda12-plugin: cleanup postInstall**
- **python3Packages.jax-cuda12-plugin: use meta.problems to handle cuda compat**
- **python3Packages.jax-cuda12-plugin: add GaetanLepage to maintainers**
- **python3Packages.jax-cuda12-plugin: add cuda to meta.teams**
- **python3Packages.jax-cuda13-pjrt: init at 0.11.1**
- **python3Packages.jax-cuda13-plugin: init at 0.11.1**
- **python3Packages.jax: fix cuda support with cuda 13**
- **python3Packages.jax: enable pytest-xdist**
- **python3Packages.jax: passthru cleanup**
- **python3Packages.jax: add cuda to meta.teams**

cc @NixOS/cuda-maintainers

---

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560004
base-commit: cf4ff064d374ec0cd3bd084efe0e0905f8d8d1ac
