From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cuda-bindings: fix tests with cuda 13.4
Date: Sat, 10 Oct 2026 22:37:09 +0000
Message-ID: <572628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
```
Using pythonRuntimeDepsCheckHook
    check_cuda_errors(cudart.cudaSetDevice(dev_id))
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i9hsy1ci9a6cm4ibqc1swki3k73rscl8-python3.14-cuda-bindings-13.4.3/lib/python3.14/site-packages/cuda/bindings/_example_helpers/helper_cuda.py", line 25, in check_cuda_errors
    raise RuntimeError(f"CUDA error code={result[0].value}({_cuda_get_error_enum(result[0])})")
RuntimeError: CUDA error code=35(b'cudaErrorInsufficientDriver')

_ test_example[/build/source/cuda_bindings/tests/../examples/3_CUDA_Features/global_to_shmem_async_copy.py] _

example = '/build/source/cuda_bindings/tests/../examples/3_CUDA_Features/global_to_shmem_async_copy.py'

    @pytest.mark.parametrize("example", examples_files)
    def test_example(example):
        has_package_requirements_or_skip(example)

        env = os.environ.copy()
        env["CUDA_BINDINGS_SKIP_EXAMPLE"] = "100"
        env["MPLBACKEND"] = "Agg"  # avoid plt.show() from blocking

        process = subprocess.run([sys.executable, example], capture_output=True, env=env)  # noqa: S603
        # returncode is a special value used in the examples to indicate that system requirements are not met.
        if process.returncode == 100:
            pytest.skip(process.stderr.decode(errors="replace").strip())
        elif process.returncode != 0:
            if process.stdout:
                print(process.stdout.decode(errors="replace"))
            if process.stderr:
                print(process.stderr.decode(errors="replace"), file=sys.stderr)
>           raise AssertionError(f"`{example}` failed ({process.returncode})")
E           AssertionError: `/build/source/cuda_bindings/tests/../examples/3_CUDA_Features/global_to_shmem_async_copy.py` failed (1)

env        = {'SHELL': '/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash', '_PYTHON_HOST_PLATFORM': 'linux-x86_64', 'NIX_BUILD_CORES': '3', 'SETUPTOOLS_SCM_PRETEND_VERSION': '13.4.3', ...}
example    = '/build/source/cuda_bindings/tests/../examples/3_CUDA_Features/global_to_shmem_async_copy.py'
process    = CompletedProcess(args=['/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14', '/build/source/cud...[0].value}({_cuda_get_error_enum(result[0])})")\nRuntimeError: CUDA error code=35(b\'cudaErrorInsufficientDriver\')\n')

tests/test_examples.py:33: AssertionError
```
cc @nixos/cuda-maintainers

Context: #488766

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572628
base-commit: 2875dff62357773741f856684f9a8c2fa738ca2c
