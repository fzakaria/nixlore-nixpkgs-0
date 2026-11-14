From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torchaudio: skip crashing test
Date: Sat, 14 Nov 2026 22:48:23 +0000
Message-ID: <588383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
```
test/torchaudio_unittest/models/tacotron2/model_test_cpu_test.py .s..... [ 79%]
....Fatal Python error: Aborted

Current thread 0x0000fffff7ff2fe0 (most recent call first):
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/autograd/graph.py", line 1113 in _engine_run_backward
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/autograd/__init__.py", line 395 in backward
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/_tensor.py", line 623 in backward
  File "/build/source/test/torchaudio_unittest/models/tacotron2/model_test_impl.py", line 323 in test_tacotron2_backward
  File "/nix/store/rwiah215ixxb7pi1djp7j7m5rjq8ja0n-python3.13-parameterized-0.9.0/lib/python3.13/site-packages/parameterized/parameterized.py", line 620 in standalone_func
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/testing/_internal/common_utils.py", line 3992 in wrapper
  File "/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/lib/python3.13/unittest/case.py", line 606 in _callTestMethod
  File "/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/lib/python3.13/unittest/case.py", line 651 in run
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/testing/_internal/common_utils.py", line 4151 in _run_custom
  File "/nix/store/1v4karhh93b3wlbfl68q8lry1aavh44x-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/testing/_internal/common_utils.py", line 4184 in run
  File "/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/lib/python3.13/unittest/case.py", line 707 in __call__
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unittest.py", line 410 in runtest
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 184 in pytest_runtest_call
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py", line 147 in _multicall
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py", line 183 in _hookexec
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py", line 197 in __call__
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 250 in <lambda>
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 361 in from_call
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 249 in call_and_report
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 139 in runtestprotocol
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py", line 118 in pytest_runtest_protocol
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py", line 147 in _multicall
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py", line 183 in _hookexec
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py", line 197 in __call__
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py", line 408 in pytest_runtestloop
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py", line 147 in _multicall
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py", line 183 in _hookexec
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py", line 197 in __call__
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py", line 384 in _main
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py", line 330 in wrap_session
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py", line 377 in pytest_cmdline_main
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py", line 147 in _multicall
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py", line 183 in _hookexec
  File "/nix/store/2hpmqfdii69xq8svgnvapjfi8yji661c-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py", line 197 in __call__
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 229 in _main
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 253 in _console_main
  File "/nix/store/dib0dkgjrnp8zfyid1g87p8p8z4qrfy5-python3.13-pytest-9.1.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 203 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, _cyutility, scipy._c>
/nix/store/ysc5fjyynwsbs81rfn7i2a7jwd272vd3-pytest-check-hook/nix-support/setup-hook: line 23:   528 Aborted                    (core dumped) /nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13 "${flagsArray[@]}"
```
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588383
base-commit: b08244d9463e7524d3dd412e643a24f5ed990eed
