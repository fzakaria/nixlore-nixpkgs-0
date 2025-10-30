From: "Nitanshu715" <152681890+Nitanshu715@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs(pkgs_lib): add structured documentation and clarify purpose of pkgs-lib utilities
Date: Thu, 30 Oct 2025 22:39:45 +0000
Message-ID: <457109.patch.a3a4949cb359@nixpkgs.nixlore.dev>
In-Reply-To: <457109@nixpkgs.nixlore.dev>
References: <457109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457109/commits/a3a4949cb3599d8f873f86ebec7192ca184d6587
X-GitHub-Login: Nitanshu715
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/default.nix | 40 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 3aa2faa88c3c..3b7a35f644db 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -1,10 +1,40 @@
-# pkgs-lib is for functions and values that can't be in lib because
-# they depend on some packages. This notably is *not* for supporting package
-# building, instead pkgs/build-support is the place for that.
+# pkgs/pkgs_lib/default.nix
+# ------------------------------------------------------------------------------
+# 📘 Purpose:
+# The pkgs-lib module provides functions and values that cannot be placed in
+# `lib/` because they have runtime dependencies on packages (`pkgs`).
+#
+# Unlike `pkgs/build-support`, this library is not meant for supporting the
+# package build process itself, but rather for utilities and helpers that
+# **consume built packages** (for example, format generators or renderers).
+#
+# ------------------------------------------------------------------------------
+# 🧩 Design Notes:
+# - `pkgs_lib` serves as an extension layer over `lib`, allowing access to
+#   higher-level functionality that depends on actual Nix packages.
+# - Any functionality defined here should remain deterministic and
+#   reproducible across systems.
+# - Functions requiring compilation, build inputs, or sandboxing should
+#   belong in `pkgs/build-support` instead.
+#
+# ------------------------------------------------------------------------------
+# ⚙️ Parameters:
+# - `lib`: The base functional library from nixpkgs (pure, package-independent utilities)
+# - `pkgs`: The full Nixpkgs package set, used for rendering, conversions, etc.
+#
+# ------------------------------------------------------------------------------
+# 📦 Exports:
+# - `formats`: A set of format renderers and generators for structured outputs
+#   (e.g., JSON, YAML, TOML, etc.), relying on package-based tooling.
+#
+# ------------------------------------------------------------------------------
 { lib, pkgs }:
+
 {
-  # setting format types and generators. These do not fit in lib/types.nix,
-  # because they depend on pkgs for rendering some formats
+  # 🧰 Formats:
+  # Defines structured format generators that depend on `pkgs` for rendering.
+  # These cannot be placed in `lib/types.nix` because they rely on external
+  # package tools for correct output serialization.
   formats = import ./formats.nix {
     inherit lib pkgs;
   };
