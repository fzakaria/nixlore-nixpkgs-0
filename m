From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] envoy: 1.36.10 -> 1.40.2
Date: Tue, 01 Dec 2026 12:00:13 +0000
Message-ID: <596076.patch.a895ab0c66cd@nixpkgs.nixlore.dev>
In-Reply-To: <596076@nixpkgs.nixlore.dev>
References: <596076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596076/commits/a895ab0c66cdb4eb7bdea534ca49f9d20d92520b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
(cherry picked from commit 1c0849832f6b186fdb5eba5b60ae2f19614f99e6)
---
 .../0001-nixpkgs-use-system-Python.patch      |   85 -
 ...03-nixpkgs-use-system-C-C-toolchains.patch |   29 -
 ...04-nixpkgs-bump-rules_rust-to-0.60.0.patch |   34 -
 .../0005-nixpkgs-pin-go-sdk-downloads.patch   |   79 -
 .../en/envoy/bazel-nix-rust.BUILD.bazel       |   33 +
 pkgs/by-name/en/envoy/bazel-nix.BUILD.bazel   |   77 +
 pkgs/by-name/en/envoy/bazel_nix.BUILD.bazel   |   68 -
 pkgs/by-name/en/envoy/bcr-bazel_registry.json |    3 +
 pkgs/by-name/en/envoy/cel_cpp_antlr.patch     |   18 +
 pkgs/by-name/en/envoy/deps.json               | 8437 +++++++++++++++++
 pkgs/by-name/en/envoy/discover-deps.py        |  280 +
 pkgs/by-name/en/envoy/fetch-repo-cache.py     |  107 +
 pkgs/by-name/en/envoy/module-overrides.bazel  |   48 +
 pkgs/by-name/en/envoy/package.nix             |  775 +-
 pkgs/by-name/en/envoy/pgv.patch               |   39 +
 .../en/envoy/rules_buf_no_download.patch      |   12 +
 pkgs/by-name/en/envoy/rules_cc_shebang.patch  |    8 +
 .../by-name/en/envoy/rules_java_shebang.patch |    8 +
 pkgs/by-name/en/envoy/rules_rust.patch        |   50 -
 pkgs/by-name/en/envoy/rules_rust_extra.patch  |   18 -
 .../en/envoy/rules_rust_skip_repin.patch      |   33 +
 pkgs/by-name/en/envoy/v8_no_pip.patch         |   21 +
 pkgs/by-name/en/envoy/wasmtime_conf.patch     |   11 +
 23 files changed, 9576 insertions(+), 697 deletions(-)
 delete mode 100644 pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch
 delete mode 100644 pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
 delete mode 100644 pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
 delete mode 100644 pkgs/by-name/en/envoy/0005-nixpkgs-pin-go-sdk-downloads.patch
 create mode 100644 pkgs/by-name/en/envoy/bazel-nix-rust.BUILD.bazel
 create mode 100644 pkgs/by-name/en/envoy/bazel-nix.BUILD.bazel
 delete mode 100644 pkgs/by-name/en/envoy/bazel_nix.BUILD.bazel
 create mode 100644 pkgs/by-name/en/envoy/bcr-bazel_registry.json
 create mode 100644 pkgs/by-name/en/envoy/cel_cpp_antlr.patch
 create mode 100644 pkgs/by-name/en/envoy/deps.json
 create mode 100644 pkgs/by-name/en/envoy/discover-deps.py
 create mode 100644 pkgs/by-name/en/envoy/fetch-repo-cache.py
 create mode 100644 pkgs/by-name/en/envoy/module-overrides.bazel
 create mode 100644 pkgs/by-name/en/envoy/pgv.patch
 create mode 100644 pkgs/by-name/en/envoy/rules_buf_no_download.patch
 create mode 100644 pkgs/by-name/en/envoy/rules_cc_shebang.patch
 create mode 100644 pkgs/by-name/en/envoy/rules_java_shebang.patch
 delete mode 100644 pkgs/by-name/en/envoy/rules_rust.patch
 delete mode 100644 pkgs/by-name/en/envoy/rules_rust_extra.patch
 create mode 100644 pkgs/by-name/en/envoy/rules_rust_skip_repin.patch
 create mode 100644 pkgs/by-name/en/envoy/v8_no_pip.patch
 create mode 100644 pkgs/by-name/en/envoy/wasmtime_conf.patch

[nixlore: this patch is 387104 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch b/pkgs/by-name/en/envoy/0001-nixpkgs-use-system-Python.patch
diff --git a/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch b/pkgs/by-name/en/envoy/0003-nixpkgs-use-system-C-C-toolchains.patch
diff --git a/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch b/pkgs/by-name/en/envoy/0004-nixpkgs-bump-rules_rust-to-0.60.0.patch
diff --git a/pkgs/by-name/en/envoy/0005-nixpkgs-pin-go-sdk-downloads.patch b/pkgs/by-name/en/envoy/0005-nixpkgs-pin-go-sdk-downloads.patch
diff --git a/pkgs/by-name/en/envoy/bazel-nix-rust.BUILD.bazel b/pkgs/by-name/en/envoy/bazel-nix-rust.BUILD.bazel
diff --git a/pkgs/by-name/en/envoy/bazel-nix.BUILD.bazel b/pkgs/by-name/en/envoy/bazel-nix.BUILD.bazel
diff --git a/pkgs/by-name/en/envoy/bazel_nix.BUILD.bazel b/pkgs/by-name/en/envoy/bazel_nix.BUILD.bazel
diff --git a/pkgs/by-name/en/envoy/bcr-bazel_registry.json b/pkgs/by-name/en/envoy/bcr-bazel_registry.json
diff --git a/pkgs/by-name/en/envoy/cel_cpp_antlr.patch b/pkgs/by-name/en/envoy/cel_cpp_antlr.patch
diff --git a/pkgs/by-name/en/envoy/deps.json b/pkgs/by-name/en/envoy/deps.json
diff --git a/pkgs/by-name/en/envoy/discover-deps.py b/pkgs/by-name/en/envoy/discover-deps.py
diff --git a/pkgs/by-name/en/envoy/fetch-repo-cache.py b/pkgs/by-name/en/envoy/fetch-repo-cache.py
diff --git a/pkgs/by-name/en/envoy/module-overrides.bazel b/pkgs/by-name/en/envoy/module-overrides.bazel
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
diff --git a/pkgs/by-name/en/envoy/pgv.patch b/pkgs/by-name/en/envoy/pgv.patch
diff --git a/pkgs/by-name/en/envoy/rules_buf_no_download.patch b/pkgs/by-name/en/envoy/rules_buf_no_download.patch
diff --git a/pkgs/by-name/en/envoy/rules_cc_shebang.patch b/pkgs/by-name/en/envoy/rules_cc_shebang.patch
diff --git a/pkgs/by-name/en/envoy/rules_java_shebang.patch b/pkgs/by-name/en/envoy/rules_java_shebang.patch
diff --git a/pkgs/by-name/en/envoy/rules_rust.patch b/pkgs/by-name/en/envoy/rules_rust.patch
diff --git a/pkgs/by-name/en/envoy/rules_rust_extra.patch b/pkgs/by-name/en/envoy/rules_rust_extra.patch
diff --git a/pkgs/by-name/en/envoy/rules_rust_skip_repin.patch b/pkgs/by-name/en/envoy/rules_rust_skip_repin.patch
diff --git a/pkgs/by-name/en/envoy/v8_no_pip.patch b/pkgs/by-name/en/envoy/v8_no_pip.patch
diff --git a/pkgs/by-name/en/envoy/wasmtime_conf.patch b/pkgs/by-name/en/envoy/wasmtime_conf.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/a895ab0c66cdb4eb7bdea534ca49f9d20d92520b.patch
