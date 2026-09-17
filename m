From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.fetchCargoVendor.gitDependencyCargoConfig: init
Date: Thu, 17 Sep 2026 17:54:27 +0000
Message-ID: <564301.patch.ca70089b9751@nixpkgs.nixlore.dev>
In-Reply-To: <564301@nixpkgs.nixlore.dev>
References: <564301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564301/commits/ca70089b9751e173d073162d80184ca25a0ac5eb
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT 5.6 Sol
---
 pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix | 4 ++++
 .../git-dependency-cargo-config/default.nix                 | 6 ++++++
 pkgs/test/default.nix                                       | 1 +
 3 files changed, 11 insertions(+)
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix
 create mode 100644 pkgs/build-support/rust/test/fetch-cargo-vendor/git-dependency-cargo-config/default.nix

diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix b/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix
new file mode 100644
index 000000000000..71a8e6e4056f
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/default.nix
@@ -0,0 +1,4 @@
+{ callPackage }:
+{
+  gitDependencyCargoConfig = callPackage ./git-dependency-cargo-config { };
+}
diff --git a/pkgs/build-support/rust/test/fetch-cargo-vendor/git-dependency-cargo-config/default.nix b/pkgs/build-support/rust/test/fetch-cargo-vendor/git-dependency-cargo-config/default.nix
new file mode 100644
index 000000000000..9e3bd0396924
--- /dev/null
+++ b/pkgs/build-support/rust/test/fetch-cargo-vendor/git-dependency-cargo-config/default.nix
@@ -0,0 +1,6 @@
+{ rustPlatform }:
+rustPlatform.fetchCargoVendor {
+  name = "git-dependency-cargo-config";
+  src = ../../import-cargo-lock/git-dependency-cargo-config;
+  hash = "sha256-rUQQ4Xrk+rW5Vgm7GK8xrK9zcwazsmBO6Q6qTCUniWc=";
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index d872ec067a7c..b9fd3f829db9 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -183,6 +183,7 @@ in
 
   buildRustCrate = recurseIntoAttrs (callPackage ../build-support/rust/build-rust-crate/test { });
   importCargoLock = recurseIntoAttrs (callPackage ../build-support/rust/test/import-cargo-lock { });
+  fetchCargoVendor = recurseIntoAttrs (callPackage ../build-support/rust/test/fetch-cargo-vendor { });
 
   vim = callPackage ./vim { };
 
