From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.pymupdf
Date: Thu, 20 Nov 2025 06:57:44 +0000
Message-ID: <463392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build -Lf. --argstr system x86_64-darwin python3.pkgs.pymupdf

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313968931

### Relevant log output
```console
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /private/tmp/nix-build-python3.13-pymupdf-1.26.6.drv-0/source
configfile: pytest.ini
collected 389 items / 14 deselected / 375 selected                             

tests/test_2548.py .                                                     [  0%]
tests/test_2634.py .                                                     [  0%]
tests/test_2904.py .                                                     [  0%]
tests/test_2907.py .                                                     [  1%]
tests/test_4141.py .                                                     [  1%]
tests/test_4503.py .                                                     [  1%]
tests/test_4505.py Fatal Python error: Illegal instruction

Current thread 0x0000000200f51200 (most recent call first):
  File "/nix/store/smrs04xjpm3shkdsnbr9ak7kys1vc36s-mupdf-1.26.10/lib/python3.13/site-packages/mupdf/__init__.py", line 53295 in pdf_choice_widget_options2
  File "/nix/store/mzf9dnswziagz4bi61p4sipi07kb5hh8-python3.13-pymupdf-1.26.6/lib/python3.13/site-packages/pymupdf/__init__.py", line 18924 in JM_choice_options
  File "/nix/store/mzf9dnswziagz4bi61p4sipi07kb5hh8-python3.13-pymupdf-1.26.6/lib/python3.13/site-packages/pymupdf/__init__.py", line 19997 in JM_get_widget_properties
  File "/nix/store/mzf9dnswziagz4bi61p4sipi07kb5hh8-python3.13-pymupdf-1.26.6/lib/python3.13/site-packages/pymupdf/__init__.py", line 24887 in _fill_widget
  File "/nix/store/mzf9dnswziagz4bi61p4sipi07kb5hh8-python3.13-pymupdf-1.26.6/lib/python3.13/site-packages/pymupdf/__init__.py", line 12799 in load_widget
  File "/nix/store/mzf9dnswziagz4bi61p4sipi07kb5hh8-python3.13-pymupdf-1.26.6/lib/python3.13/site-packages/pymupdf/__init__.py", line 13181 in widgets
  File "/private/tmp/nix-build-python3.13-pymupdf-1.26.6.drv-0/source/tests/test_4505.py", line 13 in test_4505
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 157 in pytest_pyfunc_call
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 1671 in runtest
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 178 in pytest_runtest_call
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 246 in <lambda>
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 344 in from_call
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 245 in call_and_report
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 136 in runtestprotocol
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 117 in pytest_runtest_protocol
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py", line 367 in pytest_runtestloop
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py", line 343 in _main
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: pymupdf._extra, mupdf._mupdf (total: 2)
/nix/store/xn62r9vdp3vsbc1mnbdyyzbq7hrbb399-pytest-check-hook/nix-support/setup-hook: line 23:  5575 Illegal instruction: 4     /nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/bin/python3.13 "${flagsArray[@]}"
```
### Additional context

https://github.com/echemdb/svgdigitizer/issues/274

### System metadata

x86_64-darwin...

### Notify maintainers

None :(.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463392
