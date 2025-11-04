From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] refactor: rename package to avoid conflict with an existing one
Date: Tue, 04 Nov 2025 01:14:22 +0000
Message-ID: <458304.patch.92b6b8594b36@nixpkgs.nixlore.dev>
In-Reply-To: <458304@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304/commits/92b6b8594b366fe6e26b0e342038df4a4a83cba1
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renv/default.nix     | 37 ----------------------------
 pkgs/by-name/rl/rlib-rig/package.nix | 37 ++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/re/renv/default.nix
 create mode 100644 pkgs/by-name/rl/rlib-rig/package.nix

diff --git a/pkgs/by-name/re/renv/default.nix b/pkgs/by-name/re/renv/default.nix
deleted file mode 100644
index 7ed211fb15be..000000000000
--- a/pkgs/by-name/re/renv/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-  darwin,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rig";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "r-lib";
-    repo = "rig";
-    rev = "v${version}";
-    hash = "sha256-APPc76DiJL5JjZi2jfvAx/7xHawK4H1K6uxFHBYLhIE=";
-  };
-
-  cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "The R Installation Manager";
-    homepage = "https://github.com/r-lib/rig";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ giang ];
-    mainProgram = "rig";
-  };
-}
diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
new file mode 100644
index 000000000000..723df8275f0f
--- /dev/null
+++ b/pkgs/by-name/rl/rlib-rig/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rlib-rig";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "r-lib";
+    repo = "rig";
+    rev = "v${version}";
+    hash = "sha256-APPc76DiJL5JjZi2jfvAx/7xHawK4H1K6uxFHBYLhIE=";
+  };
+
+  cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "The R Installation Manager";
+    homepage = "https://github.com/r-lib/rig";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giang ];
+    mainProgram = "rig";
+  };
+}
