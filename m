From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Mon, 15 Jun 2026 19:38:45 +0000
Message-ID: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three capability-category filters (`architectureSpecificCudaCapabilities`, `familySpecificCudaCapabilities`, `jetsonCudaCapabilities`) were computed as inline let-bindings in `backendStdenv/default.nix`. 

The logic was not reusable outside `backendStdenv`: downstream consumers that need "is this a Jetson build?" cannot read `cudaPackages.backendStdenv.hasJetsonCudaCapability` from the lib fixpoint without infinite recursion — it pulls the whole cudaPackages scope. They were forced to re-derive the logic from `_cuda.db` themselves.

Moves the three category lists into `_cuda.db` alongside `allSortedCudaCapabilities` and `cudaArchNameToCapabilities`, adds _-prefixed predicates to _cuda.lib, and updates backendStdenv to inherit from `_cuda.db`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532065
base-commit: ef3a50441b423a7fe10bcd2fb195fab67c69b964
