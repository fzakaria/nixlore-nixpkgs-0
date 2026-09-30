From: "CoffeeImpliesCode" <CoffeeImpliesCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-compute-runtime-legacy1: fix GCC 16 build
Date: Wed, 30 Sep 2026 15:48:23 +0000
Message-ID: <568713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568713
X-GitHub-Login: CoffeeImpliesCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 fails to build the runtime for Gen8/Gen9/Gen11 Intel GPUs, blocking NixOS rebuilds that include it.

Backport [Intel's include fix](https://github.com/intel/compute-runtime/commit/c1eb6c1a183c2f69e0d6e9ed5aa042fac2201217) for `-Werror=sfinae-incomplete=`.

Upstream: intel/compute-runtime#908.

Tested on x86_64-linux: sandboxed GCC 16.2 build and `ocloc-24.35.1 --help`. Driver dependencies resolve.

cc @fleaz

AI assistance: omp (openai-codex/gpt-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568713
base-commit: dc8df535a1aa923a42726665f02c5f5b98f0b906
