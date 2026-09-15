From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pnpm_12: 12.4.1 -> 12.4.2
Date: Tue, 15 Sep 2026 09:46:01 +0000
Message-ID: <563529.patch.e7d7f8202952@nixpkgs.nixlore.dev>
In-Reply-To: <563529@nixpkgs.nixlore.dev>
References: <563529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563529/commits/e7d7f82029523dcf42ca95a491435e2d69c31eb6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix       |  6 ++---
 pkgs/development/tools/pnpm/generic-rust.nix  |  6 +++++
 .../remove-pnpm-managed-cargo-sources.patch   | 24 +++++++++++++++++++
 3 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/pnpm/remove-pnpm-managed-cargo-sources.patch

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 4a00fadd35fe..9f2fd58e9f23 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,9 +53,9 @@ let
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
     };
     "12" = {
-      version = "12.4.1";
-      srcHash = "sha256-+2mJQKxNOQ/n5e+3kgmVwmKFqBq18AWt7nhN7N5COzo=";
-      cargoHash = "sha256-nUhtmg0EHU/XMY0EWc/nsdnzbpLkHjPlAlXVMj0/zsI=";
+      version = "12.4.2";
+      srcHash = "sha256-uDCiM6bqlWINH8i92oIoSM2a4EtmK8c4LLOXSftBLx0=";
+      cargoHash = "sha256-LcUEhMOUIKK0CNjvFYTMWIn5sSd6blhaulPIyr82EYg=";
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index e0fc23def387..7e13382cf884 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -34,6 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
+  patches = [
+    # upstream duplicates some sources in .cargo/config.toml
+    # that's also defined in Cargo.toml, cargo fails with duplicate definitions
+    ./remove-pnpm-managed-cargo-sources.patch
+  ];
+
   cargoBuildFlags = [
     "--bin=pnpm"
   ];
diff --git a/pkgs/development/tools/pnpm/remove-pnpm-managed-cargo-sources.patch b/pkgs/development/tools/pnpm/remove-pnpm-managed-cargo-sources.patch
new file mode 100644
index 000000000000..25178d23aa75
--- /dev/null
+++ b/pkgs/development/tools/pnpm/remove-pnpm-managed-cargo-sources.patch
@@ -0,0 +1,24 @@
+diff --git a/.cargo/config.toml b/.cargo/config.toml
+index f4c8bf73a0..ac08479baf 100644
+--- a/.cargo/config.toml
++++ b/.cargo/config.toml
+@@ -1,19 +1,3 @@
+ [alias]
+ # Do not append `--` or it will break IDEs
+ codecov = "llvm-cov nextest --workspace --exclude pnpm-integrated-benchmark --exclude pnpm-micro-benchmark --exclude pnpm-registry-mock --ignore-filename-regex tasks"
+-
+-# >>> pnpm-managed cargo sources >>>
+-[source.crates-io]
+-replace-with = "pnpm-crates-io"
+-
+-[source.pnpm-crates-io]
+-directory = ".pnpm/crates/crates-io"
+-
+-[source.pnpm-git]
+-directory = ".pnpm/crates/git"
+-
+-[source."git+https://github.com/pnpm/node-semver-rs?rev=1ae976a0023b4dec80b1a5411ccee8343f91320e"]
+-git = "https://github.com/pnpm/node-semver-rs"
+-rev = "1ae976a0023b4dec80b1a5411ccee8343f91320e"
+-replace-with = "pnpm-git"
+-# <<< pnpm-managed cargo sources <<<
