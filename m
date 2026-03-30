From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inlyne: fix build on linux
Date: Mon, 30 Mar 2026 18:29:53 +0000
Message-ID: <505067.patch.e438f4724e8c@nixpkgs.nixlore.dev>
In-Reply-To: <505067@nixpkgs.nixlore.dev>
References: <505067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505067/commits/e438f4724e8c3c379d9cd0dbdec26a13f170e34c
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inlyne/package.nix          |  7 ++++++-
 pkgs/by-name/in/inlyne/update-metrics.patch | 14 ++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/in/inlyne/update-metrics.patch

diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index bef78dac84be..5c56664215a4 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -30,7 +30,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-ueE1NKbCMBUBrrdsHkwZ5Yv6LD3tQL3ZAk2O4xoYOcw=";
   };
 
-  cargoHash = "sha256-jSUqpryUgOL0qo0gbbH4s24krrPsLOSNc6FQUEUeeUQ=";
+  cargoHash = "sha256-6TwMZNYvW1bBE+9PJUXQxP5Uz7VYsjyLabmaxcX9Mbk=";
+
+  cargoPatches = [
+    # update metrics dependency to fix Rust 1.94 compatibility
+    ./update-metrics.patch
+  ];
 
   nativeBuildInputs = [
     installShellFiles
diff --git a/pkgs/by-name/in/inlyne/update-metrics.patch b/pkgs/by-name/in/inlyne/update-metrics.patch
new file mode 100644
index 000000000000..7bfc10569354
--- /dev/null
+++ b/pkgs/by-name/in/inlyne/update-metrics.patch
@@ -0,0 +1,14 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2409,9 +2409,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "metrics"
+-version = "0.24.0"
++version = "0.24.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "8ae428771d17306715c5091d446327d1cfdedc82185c65ba8423ab404e45bf10"
++checksum = "5d5312e9ba3771cfa961b585728215e3d972c950a3eed9252aa093d6301277e8"
+ dependencies = [
+  "ahash 0.8.11",
+  "portable-atomic",
