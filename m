From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iocx: skip flaky scaling perf test
Date: Mon, 11 May 2026 14:50:11 +0000
Message-ID: <519035.c4421807289@nixpkgs.nixlore.dev>
In-Reply-To: <519035@nixpkgs.nixlore.dev>
References: <519035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519035#issuecomment-4421807289
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519035`
Commit: [`e05712d1912c977b7312848558b2e8e3b6b91c45`](https://github.com/NixOS/nixpkgs/commit/e05712d1912c977b7312848558b2e8e3b6b91c45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e05712d1912c977b7312848558b2e8e3b6b91c45..pull/519035/head))
Merge: [`374ef4696cbe548dd149e0d95d8b650644e2d44b`](https://github.com/NixOS/nixpkgs/commit/374ef4696cbe548dd149e0d95d8b650644e2d44b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25676910666

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.iocx
- python313Packages.iocx.dist
- python314Packages.iocx
- python314Packages.iocx.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.iocx
- python313Packages.iocx.dist
- python314Packages.iocx
- python314Packages.iocx.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.iocx
- python314Packages.iocx.dist

  :white_check_mark: 2 packages built:

- python313Packages.iocx
- python313Packages.iocx.dist

---

Error logs: `x86_64-darwin`

python314Packages.iocx
<pre>tests/performance/extractors/ips/test_ips_perf.py:76: AssertionError
----------------------------- Captured stdout call -----------------------------
[perf] IP 100KB: 0.0018s
[perf] IP 300KB: 0.0031s
[perf] IP 600KB: 0.0155s
[perf] IP 1000KB: 0.0169s
=============================== warnings summary ===============================
tests/robustness/extractors/filepaths/test_backtracking_safety.py:84
  /nix/build/nix-4159-2996455309/source/tests/robustness/extractors/filepaths/test_backtracking_safety.py:84: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(0.5)   # fail fast if catastrophic backtracking occurs

tests/robustness/extractors/filepaths/test_filepaths_chaos.py:81
  /nix/build/nix-4159-2996455309/source/tests/robustness/extractors/filepaths/test_filepaths_chaos.py:81: SyntaxWarning: &quot;\p&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\p&quot;? A raw string is also an option.
    &quot;%NOTCLOSED\path.exe&quot;,                      # malformed

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/performance/extractors/crypto/test_crypto_perf.py::test_crypto_scaling_behavior - AssertionError: Non-linear scaling detected
FAILED tests/performance/extractors/ips/test_ips_perf.py::test_scaling_behavior - AssertionError: Non-linear scaling detected
===== 2 failed, 658 passed, 3 skipped, 2 deselected, 2 warnings in 27.86s ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.iocx
- python313Packages.iocx.dist

  :white_check_mark: 2 packages built:

- python314Packages.iocx
- python314Packages.iocx.dist

---

Error logs: `aarch64-darwin`

python313Packages.iocx
<pre>
tests/performance/extractors/crypto/test_crypto_perf.py:113: AssertionError
----------------------------- Captured stdout call -----------------------------
[perf] crypto 300KB: 0.0006s
[perf] crypto 600KB: 0.0009s
[perf] crypto 1000KB: 0.0019s
[perf] crypto 1500KB: 0.0059s
=============================== warnings summary ===============================
tests/robustness/extractors/filepaths/test_backtracking_safety.py:84
  /nix/build/nix-4511-1649190702/source/tests/robustness/extractors/filepaths/test_backtracking_safety.py:84: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(0.5)   # fail fast if catastrophic backtracking occurs

tests/robustness/extractors/filepaths/test_filepaths_chaos.py:81
  /nix/build/nix-4511-1649190702/source/tests/robustness/extractors/filepaths/test_filepaths_chaos.py:81: SyntaxWarning: invalid escape sequence &#x27;\p&#x27;
    &quot;%NOTCLOSED\path.exe&quot;,                      # malformed

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/performance/extractors/crypto/test_crypto_perf.py::test_crypto_scaling_behavior - AssertionError: Non-linear scaling detected
====== 1 failed, 659 passed, 3 skipped, 2 deselected, 2 warnings in 8.59s ======</pre>
