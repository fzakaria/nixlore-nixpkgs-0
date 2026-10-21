From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: 1.29.0 -> 1.29.1
Date: Wed, 21 Oct 2026 13:29:22 +0000
Message-ID: <576836.patch.968b929a8717@nixpkgs.nixlore.dev>
In-Reply-To: <576836@nixpkgs.nixlore.dev>
References: <576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576836/commits/968b929a871799ec6c3bbc11b7812e25b0ae84e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/2026/09/01/Rustup-1.29.1/
changelog: https://github.com/rust-lang/rustup/blob/1.29.1/CHANGELOG.md
(cherry picked from commit 6086a21dcb5913553f04fdf6a56c6eb34f58bfd5)
---
 .../rust/rustup/0001-dynamically-patchelf-binaries.patch | 6 +++---
 pkgs/development/tools/rust/rustup/default.nix           | 9 ++++++---
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index edb83da77139..d4aa4e9087ce 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -1,8 +1,8 @@
 diff --git a/src/dist/component/package.rs b/src/dist/component/package.rs
-index dc545d4b62..4dd8ade86e 100644
+index 28e22f8635..568097ccf0 100644
 --- a/src/dist/component/package.rs
 +++ b/src/dist/component/package.rs
-@@ -130,6 +130,7 @@
+@@ -132,6 +132,7 @@
                      } else {
                          builder.move_file(path.clone(), &src_path)?
                      }
@@ -10,7 +10,7 @@ index dc545d4b62..4dd8ade86e 100644
                  }
                  ComponentPartKind::Dir => {
                      if self.copy {
-@@ -152,6 +153,176 @@
+@@ -154,6 +155,176 @@
      }
  }
  
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index e191a9b2e151..a475a97b6130 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -25,16 +25,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup";
-  version = "1.29.0";
+  version = "1.29.1";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rustup";
     tag = finalAttrs.version;
-    hash = "sha256-jbB0nmXtc95Ac+YfmyELh6n5OTRMmeDPT4OFIlJNrZc=";
+    hash = "sha256-zL/N2Bx3HIEzrRQQVdTQ7VnSoNNbqe8FE26GcjwHSjM=";
   };
 
-  cargoHash = "sha256-m/KoXNJh00zYKZo7MIJsBvo4zldfKdofrUh8AItJqXI=";
+  cargoHash = "sha256-soSeDzZzIPxR9cham+0VQfI21LgLX5o/9r00xK7fNHY=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -91,6 +91,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # reaches out to the network to test TLS roots, which can't be done in the
     # build sandbox
     "--skip=suite::static_roots::store_static_roots"
+    # tries to hide the cc from rustup by setting PATH to an empty directory,
+    # but this doesn't work due to how nixpkgs wraps binaries
+    "--skip=suite::cli_inst_interactive::install_warns_if_default_linker_missing"
   ];
 
   postInstall = ''
