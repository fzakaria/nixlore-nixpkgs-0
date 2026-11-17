From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.pendulum: 3.2.0 -> 3.3.0
Date: Tue, 17 Nov 2026 09:42:38 +0000
Message-ID: <589427.patch.c82dc29aaff0@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/c82dc29aaff01f699ad9b50eb6fbc445af274434
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sdispater/pendulum/blob/3.3.0/CHANGELOG.md
---
 .../python-modules/pendulum/default.nix       | 13 ++-----
 .../pendulum/delete-obsolete-cargo-toml.patch | 39 -------------------
 2 files changed, 3 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index a4c64e2c7643..5106c031e3c4 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -18,28 +18,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pendulum";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-pendulum";
     repo = "pendulum";
     tag = finalAttrs.version;
-    hash = "sha256-zpBymeYhCy+yu6RPhOuN5xOVk6928hd3+oRsfiBPPuY=";
+    hash = "sha256-BZZhSvO9G9EIY3yEVmufZzPqIFfVlTZkPqJowhHCjdY=";
   };
 
-  patches = [
-    # Fix the build on Darwin.
-    #
-    # <https://github.com/python-pendulum/pendulum/pull/979>
-    ./delete-obsolete-cargo-toml.patch
-  ];
-
   cargoRoot = "rust";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/rust";
-    hash = "sha256-tC65lxI561ygOhBFujWzGk32XiQH6QB42nqboWSfQrg=";
+    hash = "sha256-Mkd5/UtxGppysFX3WoYtYqatHW4J3q7iH9MBN/jSfZM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch b/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch
deleted file mode 100644
index 5e841e26145f..000000000000
--- a/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From dd0c442ab1f50f19dde95875b39a6a4463e6e835 Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Sat, 4 Jul 2026 18:18:19 +0100
-Subject: [PATCH] Delete obsolete `.cargo/config.toml`
-
-Maturin adds these flags by itself, but the presence of this file can
-seemingly cause them to not get added at all in some environments,
-likely related to them using their own `.cargo/config.toml` file.
-
-This was possibly caused by
-<https://github.com/PyO3/maturin/commit/74baa6714808eae61ac330c972d22a9122f9b190>,
-as we noticed it when bumping Maturin past that commit in
-Nixpkgs. Removing the file fixes the macOS build in our environment.
----
- rust/.cargo/config.toml | 15 ---------------
- 1 file changed, 15 deletions(-)
- delete mode 100644 rust/.cargo/config.toml
-
-diff --git a/rust/.cargo/config.toml b/rust/.cargo/config.toml
-deleted file mode 100644
-index f0ba8af4..00000000
---- a/rust/.cargo/config.toml
-+++ /dev/null
-@@ -1,15 +0,0 @@
--[build]
--rustflags = []
--
--# see https://pyo3.rs/main/building_and_distribution.html#macos
--[target.x86_64-apple-darwin]
--rustflags = [
--  "-C", "link-arg=-undefined",
--  "-C", "link-arg=dynamic_lookup",
--]
--
--[target.aarch64-apple-darwin]
--rustflags = [
--  "-C", "link-arg=-undefined",
--  "-C", "link-arg=dynamic_lookup",
--]
