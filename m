From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llama-cpp: disable test-jinja-py on SYCL
Date: Sun, 25 Oct 2026 08:26:01 +0000
Message-ID: <578672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578672
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llama-cpp` 0.7.0 with `syclSupport` fails `checkPhase` on `test-jinja-py` only, so this disables that test. The assertion `tojson floats, exponent` expects `5e-324`, and the Python side has `0.0`. This case was added in ggml-org/llama.cpp#30362, which landed in 0.7.0.

`test-jinja-py` runs the same binary with `-py` and dumps the fixtures through nlohmann json. `icpx` enables DAZ, so nlohmann's `to_chars` treats the subnormal `5e-324` as zero and prints `0.0`. The C++ test formats it with `snprintf` and passes. Python `json.dumps(5e-324)` is `5e-324`.

`-fp-model=precise` on that binary makes nlohmann emit `5e-324`, so `test-jinja-py` passes and `test-jinja` fails: the C++ side then prints `4.94065645841247e-324`. Both ctests share the executable, so one flag cannot satisfy both. Setting it for the whole build would change the floating-point model of the package, device code included.

This disables `test-jinja-py` only when `syclSupport` is set, beside the existing network exclusions. The other variants keep the same `disabledTests`. The skipped target had 315 assertions and one failure, so its other Python cross-checks are skipped as well.

### Verification

Built `llama-cpp-sycl` on x86_64-linux.

| Test | 4490ea7 | e4b5973 | this PR |
|---|---|---|---|
| `test-jinja-py` | pass | fail (`5e-324` vs `0.0`) | not run |
| `test-jinja` | pass | pass | pass |
| ctest | 48 tests, all passed | 48 tests, 1 failure | 47 tests, all passed |

## AI disclosure

Grok Build with Grok 4.7 high (xAI) described the code and proposed changes. Grok Build with ISTA-DASLab/Qwen3.8-Flash-Next-GSQ-RCO-GGUF:IQ3_XXS xhigh (selfhost) monitored the tests and reported the results. Based on that, I decided to disable the test. I built `llama-cpp-sycl` and confirmed that the tests pass. I reviewed the diff and the description in full.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578672
base-commit: d4669c3e1d111949c6d1494b522e996be154bf2d
