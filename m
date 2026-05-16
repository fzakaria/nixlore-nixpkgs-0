From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.prosemble: init at 2.5.0
Date: Sat, 16 May 2026 12:53:16 +0000
Message-ID: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add prosemble — a JAX-based library for research and application of prototype-based machine learning methods and other interpretable models with GPU acceleration.

- 114 models: supervised classification, one-class novelty detection, unsupervised clustering, topological learning, Riemannian manifold learning, differentiating kernels
- Pure functional JAX with JIT compilation, lax.scan training loops, mixed precision, mini-batch support
- Multi-device data parallelism, gradient checkpointing
- ONNX export for 88/114 models (including reject option support)
- Custom LVQ optimizers, curriculum learning, prototype regularization
- Published on PyPI: https://pypi.org/project/prosemble/2.5.0/
- Supersedes #518865 (accidentally closed by force-push).

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested via one or more of the following methods
  - [x] Built by nix-build (1522 tests passing, 7 skipped)
  - [x] Package tests at passthru.tests (pytestCheckHook with full test suite)
  - [x] Tested basic functionality of all binary files — N/A (library, no binaries)
  - [x] Tested compilation of all packages that depend on this change using nixpkgs-review
    - No reverse dependencies (new package)
- [x] Ensured that relevant documentation is up to date
- [x] Fits CONTRIBUTING.md
- [x] Added myself to maintainer list

## Notes for reviewers

- Uses fetchFromGitHub as source (per reviewer request on #518865)
- Pure Python package — works on all platforms
- JAX, jaxlib, chex and optax are runtime dependencies since 2.5.0 (`import prosemble` needs them); CPU-only is sufficient for the tests
- No tests disabled: 2.5.0 no longer uses geomstats, so test_riemannian_neural_gas.py runs again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520903
base-commit: 2bd6aac7ead5d279bbbaabe5bc907bdc0f7e9944
