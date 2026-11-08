From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 11:49:29 +0000
Message-ID: <584909.c6721110979@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#issuecomment-6721110979
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#584909](https://github.com/NixOS/nixpkgs/pull/584909)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 584909 -a nixosTests.blint`
Commit: [`8af2bb170419476769149b4bb9553359483729a4`](https://github.com/NixOS/nixpkgs/commit/8af2bb170419476769149b4bb9553359483729a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8af2bb170419476769149b4bb9553359483729a4..pull/584909/head))
Merge: [`05ef1956e4dd0cfc885d461a229a83976de5a304`](https://github.com/NixOS/nixpkgs/commit/05ef1956e4dd0cfc885d461a229a83976de5a304)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/42476571785

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.blint

  :white_check_mark: 10 packages built:

- blint
- blint.dist
- python313Packages.multi-demangle
- python313Packages.multi-demangle.dist
- python313Packages.wasm-tools
- python313Packages.wasm-tools.dist
- python314Packages.multi-demangle
- python314Packages.multi-demangle.dist
- python314Packages.wasm-tools
- python314Packages.wasm-tools.dist

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- blint
- blint.dist
- nixosTests.blint
- python313Packages.wasm-tools
- python313Packages.wasm-tools.dist
- python314Packages.wasm-tools
- python314Packages.wasm-tools.dist

  :white_check_mark: 4 packages built:

- python313Packages.multi-demangle
- python313Packages.multi-demangle.dist
- python314Packages.multi-demangle
- python314Packages.multi-demangle.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- blint
- blint.dist

  :white_check_mark: 8 packages built:

- python313Packages.multi-demangle
- python313Packages.multi-demangle.dist
- python313Packages.wasm-tools
- python313Packages.wasm-tools.dist
- python314Packages.multi-demangle
- python314Packages.multi-demangle.dist
- python314Packages.wasm-tools
- python314Packages.wasm-tools.dist

---

Error logs: `aarch64-darwin`

blint
<pre>tests/test_api.py::test_analyze_multi_member_ipa_returns_no_single_metadata
tests/test_macos_host_plugins.py::test_run_default_mode_exports_host_plugin_and_fires_the_info_rule
tests/test_runners.py::test_run_default_mode_isolates_failing_ipa_member
tests/test_runners.py::test_run_default_mode_non_dict_plist_ipas_no_crash_no_leak
  /nix/build/nix-8548-935151103/source/blint/lib/binary_macho.py:712: RuntimeWarning: 0 is not a valid CPU_TYPE.
    metadata[&quot;cpu_type&quot;] = enum_to_str(header.cpu_type)

tests/test_api.py::test_analyze_single_member_ipa_returns_that_metadata
tests/test_api.py::test_analyze_multi_member_ipa_returns_no_single_metadata
tests/test_macos_host_plugins.py::test_run_default_mode_exports_host_plugin_and_fires_the_info_rule
tests/test_runners.py::test_run_default_mode_isolates_failing_ipa_member
tests/test_runners.py::test_run_default_mode_non_dict_plist_ipas_no_crash_no_leak
  /nix/build/nix-8548-935151103/source/blint/lib/binary_macho.py:253: RuntimeWarning: 0 is not a valid CPU_TYPE.
    &quot;ARM64&quot; in str(header.cpu_type).upper()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_binary.py::test_universal_binary_attributes_properties_per_slice - assert False is True
FAILED tests/test_binary.py::test_macho_metadata_exposes_filetype - AssertionError: assert None == &#x27;EXECUTE&#x27;
= 2 failed, 1963 passed, 317 skipped, 9 deselected, 10 warnings in 125.06s (0:02:05) =</pre>
