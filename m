From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.importCargoLock.gitDependencyCargoConfig: init
Date: Thu, 17 Sep 2026 17:54:26 +0000
Message-ID: <564301.patch.661c60e4dd1b@nixpkgs.nixlore.dev>
In-Reply-To: <564301@nixpkgs.nixlore.dev>
References: <564301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564301/commits/661c60e4dd1b2a1c66a1816f65f55791adb4d7b8
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT 5.6 Sol
---
 .../rust/test/import-cargo-lock/default.nix         |  1 +
 .../git-dependency-cargo-config/Cargo.lock          | 13 +++++++++++++
 .../git-dependency-cargo-config/default.nix         |  8 ++++++++
 3 files changed, 22 insertions(+)
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/Cargo.lock
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/default.nix

diff --git a/pkgs/build-support/rust/test/import-cargo-lock/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
index c9d93892cc2b..b646585592b9 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/default.nix
+++ b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
@@ -17,6 +17,7 @@
       { };
   gitDependencyTag = callPackage ./git-dependency-tag { };
   gitDependencyBranch = callPackage ./git-dependency-branch { };
+  gitDependencyCargoConfig = callPackage ./git-dependency-cargo-config { };
   maturin = maturin.tests.pyo3;
   v1 = callPackage ./v1 { };
   gitDependencyWorkspaceInheritance = callPackage ./git-dependency-workspace-inheritance {
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/Cargo.lock b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/Cargo.lock
new file mode 100644
index 000000000000..df02f05299c3
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/Cargo.lock
@@ -0,0 +1,13 @@
+version = 3
+
+[[package]]
+name = "fixture"
+version = "0.1.0"
+dependencies = [
+ "bootloader",
+]
+
+[[package]]
+name = "bootloader"
+version = "0.11.17"
+source = "git+https://github.com/rust-osdev/bootloader.git?rev=3d7f72e36d4101ecf78b70cef2475d700bb01721#3d7f72e36d4101ecf78b70cef2475d700bb01721"
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/default.nix
new file mode 100644
index 000000000000..524344de7be0
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-cargo-config/default.nix
@@ -0,0 +1,8 @@
+{ rustPlatform }:
+rustPlatform.importCargoLock {
+  lockFile = ./Cargo.lock;
+  outputHashes = {
+    # Bootloader's .cargo/config.toml enables bindeps, which are required to parse its manifest.
+    "bootloader-0.11.17" = "sha256-mLm5M1HLipN1EzS1zbDgMxMOqNySivGsK8+i0uOmoFM=";
+  };
+}
