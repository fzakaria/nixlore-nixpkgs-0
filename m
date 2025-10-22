From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: fix CVE-2025-62518
Date: Wed, 22 Oct 2025 02:29:42 +0000
Message-ID: <454422.patch.a1d2687541d9@nixpkgs.nixlore.dev>
In-Reply-To: <454422@nixpkgs.nixlore.dev>
References: <454422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454422/commits/a1d2687541d9ddfee2f875fec8918ef7d2e9c9a0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/CVE-2025-62518.patch       | 25 +++++++++++++++++++
 pkgs/by-name/uv/uv/package.nix                |  6 ++++-
 .../python-modules/uv-build/default.nix       |  1 +
 3 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/uv/uv/CVE-2025-62518.patch

diff --git a/pkgs/by-name/uv/uv/CVE-2025-62518.patch b/pkgs/by-name/uv/uv/CVE-2025-62518.patch
new file mode 100644
index 000000000000..3f891e47920c
--- /dev/null
+++ b/pkgs/by-name/uv/uv/CVE-2025-62518.patch
@@ -0,0 +1,25 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -173,9 +173,9 @@
+ 
+ [[package]]
+ name = "astral-tokio-tar"
+-version = "0.5.2"
++version = "0.5.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1abb2bfba199d9ec4759b797115ba6ae435bdd920ce99783bb53aeff57ba919b"
++checksum = "ec179a06c1769b1e42e1e2cbe74c7dcdb3d6383c838454d063eaac5bbb7ebbe5"
+ dependencies = [
+  "filetime",
+  "futures-core",
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -76,7 +76,7 @@
+ anyhow = { version = "1.0.89" }
+ arcstr = { version = "1.2.0" }
+ arrayvec = { version = "0.7.6" }
+-astral-tokio-tar = { version = "0.5.1" }
++astral-tokio-tar = { version = "0.5.6" }
+ async-channel = { version = "2.3.1" }
+ async-compression = { version = "0.4.12", features = ["bzip2", "gzip", "xz", "zstd"] }
+ async-trait = { version = "0.1.82" }
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index b3030520b1da..82dc8b4ebf66 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -27,7 +27,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-949PYCKaZqaXFb2GFjTgpZr/b3R61Tf4lHSgGiZv0kA=";
   };
 
-  cargoHash = "sha256-ybhEzHlTuXoSV/3d1soA8Y7EpiphBEBXSlf2gWyiKnw=";
+  cargoPatches = [
+    ./CVE-2025-62518.patch
+  ];
+
+  cargoHash = "sha256-NxhOjfdfRPVAxpvK29NwFuKkXQkHOSNN0bVFOSSKQxs=";
 
   buildInputs = [
     rust-jemalloc-sys
diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index 9f327097992d..3b4b4297fa22 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -13,6 +13,7 @@ buildPythonPackage {
   inherit (pkgs.uv)
     version
     src
+    patches
     cargoDeps
     cargoBuildFlags
     ;
