From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-back: fix build on current version
Date: Sat, 15 Nov 2025 11:44:07 +0000
Message-ID: <461889.patch.bb779e49cbaa@nixpkgs.nixlore.dev>
In-Reply-To: <461889@nixpkgs.nixlore.dev>
References: <461889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461889/commits/bb779e49cbaa8f0027069d108b55ce8983624ecd
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-back/package.nix          |  7 +++++--
 pkgs/by-name/i3/i3-back/remove-feature.patch | 22 ++++++++++++++++++++
 2 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/i3/i3-back/remove-feature.patch

diff --git a/pkgs/by-name/i3/i3-back/package.nix b/pkgs/by-name/i3/i3-back/package.nix
index 32f12dcbec37..618f3df4de4f 100644
--- a/pkgs/by-name/i3/i3-back/package.nix
+++ b/pkgs/by-name/i3/i3-back/package.nix
@@ -16,8 +16,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-xGfX7ttWrcIVhy+MkR5RZr2DCAwIKwGu7zkafHcrjaE=";
   };
 
-  # The tool needs a nightly compiler.
-  RUSTC_BOOTSTRAP = 1;
+  patches = [
+    # `let_chain` feature is not needed anymore with 1.90.
+    # See https://github.com/Cretezy/i3-back/pull/5
+    ./remove-feature.patch
+  ];
 
   cargoHash = "sha256-o/um/Ugm3GfDz1daBKxoDD7ailUu6QJ0rj5jcKWB0lM=";
 
diff --git a/pkgs/by-name/i3/i3-back/remove-feature.patch b/pkgs/by-name/i3/i3-back/remove-feature.patch
new file mode 100644
index 000000000000..ce6a8775ed99
--- /dev/null
+++ b/pkgs/by-name/i3/i3-back/remove-feature.patch
@@ -0,0 +1,22 @@
+diff --git a/Cargo.toml b/Cargo.toml
+index 68cbda32f3..0e3f6ad1f6 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -1,7 +1,7 @@
+ [package]
+ name = "i3-back"
+ version = "0.3.2"
+-edition = "2021"
++edition = "2024"
+ description = "An i3/Sway utility to switch focus to your last focused window. Allows for behavior similar to Alt+Tab on other desktop environments."
+ repository = "https://github.com/Cretezy/i3-back"
+ homepage = "https://github.com/Cretezy/i3-back"
+diff --git a/src/main.rs b/src/main.rs
+index e11a2a7550..91a34cab07 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -1,4 +1,3 @@
+-#![feature(let_chains)]
+ use std::process;
+ use std::thread;
+ use std::time::Duration;
