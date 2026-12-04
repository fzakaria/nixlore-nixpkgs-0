From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.array-record: add aarch64-linux and aarch64-darwin support
Date: Fri, 04 Dec 2026 15:07:22 +0000
Message-ID: <597535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.grain: fix darwin build**
- **python3Packages.torchtitan: fix aarch64-linux tests**
- **python3Packages.tensorflow-datasets: mark darwin as bad platform**
- **python3Packages.array-record: add aarch64-linux and aarch64-darwin support**

`array-record` now fetches the upstream PyPI wheels for `aarch64-linux` and `aarch64-darwin` too, which makes `grain` and its reverse dependencies available on those platforms.
The first three commits fix the packages that this newly exposes:
- `grain` (darwin): the bazel `BUILD` file collides with setuptools' `build/` dir on case-insensitive filesystems; pytest's rootdir was crawling `/nix/store`; `profiler_test` needs local networking.
- `torchtitan` (aarch64-linux): skip tests failing with `torch.compile on current platform is not supported for CPU` / `Failed to initialize cpuinfo!`.
- `tensorflow-datasets` (darwin): importing `tensorflow` segfaults in `preload_check` during test collection, once other native extensions are loaded.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---

This PR was prepared with the assistance of an LLM (Claude Code, claude-opus-5-5).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597535
base-commit: cf0307a5589fb705a11d3969614bcb4e9990073a
