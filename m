From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gitBootstrap: init from gitMinimal
Date: Sat, 10 Oct 2026 20:49:53 +0000
Message-ID: <572595.patch.40daf7a2cbb3@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/40daf7a2cbb30e41778e8990bd40d7a1892f12df
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes a copy of gitMinimal just for the bootstrap. Unlike gitMininmal,
gitBoostrap should never become a runtime dependency. See in later
commits how making that distinction helps.

gitBootstrap has the same store path as gitMinimal today, so this commit
causes no rebuild.

Assisted-by: Claude Code (claude-opus-5)
---
 .../build-support/rust/fetch-cargo-vendor.nix |  4 +--
 pkgs/by-name/gi/gitBootstrap/package.nix      | 26 +++++++++++++++++++
 .../python-modules/hatch-vcs/default.nix      |  4 +--
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 31 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitBootstrap/package.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index b37199c022f6..47687668273a 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -5,7 +5,7 @@
   writers,
   python3,
   cargo,
-  gitMinimal,
+  gitBootstrap,
   nix-prefetch-git,
   cacert,
 }:
@@ -31,7 +31,7 @@ let
   } (builtins.readFile ./replace-workspace-values.py);
 
   nix-prefetch-git' = nix-prefetch-git.override {
-    git = gitMinimal;
+    git = gitBootstrap;
     # break loop of nix-prefetch-git -> git-lfs -> asciidoctor -> ruby (yjit) -> fetchCargoVendor -> nix-prefetch-git
     # Cargo does not currently handle git-lfs: https://github.com/rust-lang/cargo/issues/9692
     git-lfs = null;
diff --git a/pkgs/by-name/gi/gitBootstrap/package.nix b/pkgs/by-name/gi/gitBootstrap/package.nix
new file mode 100644
index 000000000000..52143117c967
--- /dev/null
+++ b/pkgs/by-name/gi/gitBootstrap/package.nix
@@ -0,0 +1,26 @@
+{
+  git,
+  stdenv,
+  cargo,
+  curl,
+  curlMinimal,
+  ...
+}@args:
+git.override (
+  {
+    withManual = false;
+    osxkeychainSupport = false;
+    pythonSupport = false;
+    perlSupport = false;
+    rustSupport = false; # Needed for bootstrap
+    withpcre2 = false;
+    cargo = cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
+    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
+  }
+  // removeAttrs args [
+    "git"
+    "cargo"
+    "curl"
+    "curlMinimal"
+  ]
+)
diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 8e96371db704..ed728610675a 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  gitMinimal,
+  gitBootstrap,
   hatchling,
   setuptools-scm,
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   inherit doCheck;
 
   nativeCheckInputs = [
-    gitMinimal
+    gitBootstrap
     pytestCheckHook
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e257fba0a5f..1abfe0dcf664 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -456,7 +456,7 @@ with pkgs;
 
   fetchgit =
     (callPackage ../build-support/fetchgit {
-      git = buildPackages.gitMinimal;
+      git = buildPackages.gitBootstrap;
       cacert = buildPackages.cacert;
       git-lfs = buildPackages.git-lfs;
     })
