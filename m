From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerogramme: 0.3.0 -> 0.5.1
Date: Fri, 13 Nov 2026 10:07:24 +0000
Message-ID: <587594.patch.5a0233eeedff@nixpkgs.nixlore.dev>
In-Reply-To: <587594@nixpkgs.nixlore.dev>
References: <587594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587594/commits/5a0233eeedff251759cc0e027261260216c6698c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../ae/aerogramme/0001-update-time-rs.patch   | 59 -------------------
 pkgs/by-name/ae/aerogramme/package.nix        | 41 +++++++------
 2 files changed, 22 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/ae/aerogramme/0001-update-time-rs.patch

diff --git a/pkgs/by-name/ae/aerogramme/0001-update-time-rs.patch b/pkgs/by-name/ae/aerogramme/0001-update-time-rs.patch
deleted file mode 100644
index cbfffbe09018..000000000000
--- a/pkgs/by-name/ae/aerogramme/0001-update-time-rs.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From ad754664a05808bdbb976906a86ad0b08f16eb32 Mon Sep 17 00:00:00 2001
-From: wxt <3264117476@qq.com>
-Date: Tue, 24 Sep 2024 20:38:19 +0800
-Subject: [PATCH] update time-rs
-
----
- Cargo.lock | 16 ++++++++++++----
- 1 file changed, 12 insertions(+), 4 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 0a159ae..cf6b1c4 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2468,6 +2468,12 @@ dependencies = [
-  "num-traits",
- ]
- 
-+[[package]]
-+name = "num-conv"
-+version = "0.1.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
-+
- [[package]]
- name = "num-integer"
- version = "0.1.45"
-@@ -3579,12 +3585,13 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.31"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f657ba42c3f86e7680e53c8cd3af8abbe56b5491790b46e22e19c0d57463583e"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "itoa",
-+ "num-conv",
-  "powerfmt",
-  "serde",
-  "time-core",
-@@ -3599,10 +3606,11 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.16"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "26197e33420244aeb70c3e8c78376ca46571bc4e701e4791c2cd9f57dcb3a43f"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-+ "num-conv",
-  "time-core",
- ]
- 
--- 
-2.46.0
-
diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index f9af4d4146ec..42a17c87538f 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -1,45 +1,48 @@
 {
   lib,
   rustPlatform,
-  fetchgit,
+  fetchFromGitHub,
   nix-update-script,
   pkg-config,
   openssl,
   libsodium,
+  aws-lc,
+  zstd,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aerogramme";
-  version = "0.3.0";
+  version = "0.5.1";
 
-  src = fetchgit {
-    url = "https://git.deuxfleurs.fr/Deuxfleurs/aerogramme/";
+  src = fetchFromGitHub {
+    owner = "deuxfleurs-org";
+    repo = "aerogramme";
     tag = finalAttrs.version;
-    hash = "sha256-ER+P/XGqNzTLwDLK5EBZq/Dl29ZZKl2FdxDb+oLEJ8Y=";
+    hash = "sha256-YNCTrEH7/p//q8HmWJZ1smtWJVcisVmlC/Eh7AOlU2M=";
   };
 
-  cargoPatches = [
-    ./0001-update-time-rs.patch
-  ];
-
-  cargoHash = "sha256-GPj8qhfKgfAadQD9DJafN4ec8L6oY62PS/w/ljkPHpw=";
+  # git.deuxfleurs.fr is not letting shallow clones of commits and getting timedout
+  postUnpack = ''
+    substituteInPlace "$sourceRoot/Cargo.lock" \
+      --replace-fail "https://git.deuxfleurs.fr/Deuxfleurs/garage.git" "https://github.com/deuxfleurs-org/garage.git"
+    substituteInPlace "$sourceRoot/Cargo.toml" \
+      --replace-fail "https://git.deuxfleurs.fr/Deuxfleurs/garage.git" "https://github.com/deuxfleurs-org/garage.git"
+  '';
 
-  # disable network tests as Nix sandbox breaks them
-  doCheck = false;
-
-  env = {
-    # get openssl-sys to use pkg-config
-    OPENSSL_NO_VENDOR = true;
-    RUSTC_BOOTSTRAP = true;
-    RUSTFLAGS = "--cfg=rustix_use_libc";
-  };
+  cargoHash = "sha256-6saVYAUoIs1gI2JCXLUZjEQru4o+D4TzD3SY/Tnaf2c=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
     libsodium
+    aws-lc
+    zstd
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
