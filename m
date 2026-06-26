From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python{313,314}Packages.pendulum: fix the build on Darwin
Date: Fri, 26 Jun 2026 23:17:41 +0000
Message-ID: <535855.patch.353395589e94@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855/commits/353395589e940085048c8c94aa2431b70deaecd6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pendulum/default.nix       | 12 +++---
 .../pendulum/delete-obsolete-cargo-toml.patch | 39 +++++++++++++++++++
 2 files changed, 46 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 662acb08c292..0ca5fd267f9e 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -7,9 +7,6 @@
   # build-system
   rustPlatform,
 
-  # native dependencies
-  iconv,
-
   # dependencies
   python-dateutil,
   tzdata,
@@ -31,6 +28,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-zpBymeYhCy+yu6RPhOuN5xOVk6928hd3+oRsfiBPPuY=";
   };
 
+  patches = [
+    # Fix the build on Darwin.
+    #
+    # <https://github.com/python-pendulum/pendulum/pull/979>
+    ./delete-obsolete-cargo-toml.patch
+  ];
+
   cargoRoot = "rust";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
@@ -43,8 +47,6 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];
-
   dependencies = [
     python-dateutil
     tzdata
diff --git a/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch b/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch
new file mode 100644
index 000000000000..5e841e26145f
--- /dev/null
+++ b/pkgs/development/python-modules/pendulum/delete-obsolete-cargo-toml.patch
@@ -0,0 +1,39 @@
+From dd0c442ab1f50f19dde95875b39a6a4463e6e835 Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Sat, 4 Jul 2026 18:18:19 +0100
+Subject: [PATCH] Delete obsolete `.cargo/config.toml`
+
+Maturin adds these flags by itself, but the presence of this file can
+seemingly cause them to not get added at all in some environments,
+likely related to them using their own `.cargo/config.toml` file.
+
+This was possibly caused by
+<https://github.com/PyO3/maturin/commit/74baa6714808eae61ac330c972d22a9122f9b190>,
+as we noticed it when bumping Maturin past that commit in
+Nixpkgs. Removing the file fixes the macOS build in our environment.
+---
+ rust/.cargo/config.toml | 15 ---------------
+ 1 file changed, 15 deletions(-)
+ delete mode 100644 rust/.cargo/config.toml
+
+diff --git a/rust/.cargo/config.toml b/rust/.cargo/config.toml
+deleted file mode 100644
+index f0ba8af4..00000000
+--- a/rust/.cargo/config.toml
++++ /dev/null
+@@ -1,15 +0,0 @@
+-[build]
+-rustflags = []
+-
+-# see https://pyo3.rs/main/building_and_distribution.html#macos
+-[target.x86_64-apple-darwin]
+-rustflags = [
+-  "-C", "link-arg=-undefined",
+-  "-C", "link-arg=dynamic_lookup",
+-]
+-
+-[target.aarch64-apple-darwin]
+-rustflags = [
+-  "-C", "link-arg=-undefined",
+-  "-C", "link-arg=dynamic_lookup",
+-]
