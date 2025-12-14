From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] fcp: fix build
Date: Sun, 14 Dec 2025 03:00:45 +0000
Message-ID: <470595.patch.637008b3e415@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/637008b3e415b004720fc5c16d7f7aabae81aaa7
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was caused by a trailing semicolon in a macro used as
expressions, which would be rejected by future Rust compilers.

Closes #471144
---
 .../fc/fcp/0002-trailing-semicolon-in-macro.patch   | 13 +++++++++++++
 pkgs/by-name/fc/fcp/package.nix                     |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcp/0002-trailing-semicolon-in-macro.patch

diff --git a/pkgs/by-name/fc/fcp/0002-trailing-semicolon-in-macro.patch b/pkgs/by-name/fc/fcp/0002-trailing-semicolon-in-macro.patch
new file mode 100644
index 000000000000..829ad178ab70
--- /dev/null
+++ b/pkgs/by-name/fc/fcp/0002-trailing-semicolon-in-macro.patch
@@ -0,0 +1,13 @@
+diff --git a/src/filesystem.rs b/src/filesystem.rs
+index 28c2a01..cfc8fcb 100644
+--- a/src/filesystem.rs
++++ b/src/filesystem.rs
+@@ -44,7 +44,7 @@ wrap2!(copy, fs, u64);
+ 
+ macro_rules! make_error_message {
+     ($path:ident) => {
+-        |err| Error::new(format!("{}: {}", $path.display(), err));
++        |err| Error::new(format!("{}: {}", $path.display(), err))
+     };
+ }
+ 
diff --git a/pkgs/by-name/fc/fcp/package.nix b/pkgs/by-name/fc/fcp/package.nix
index 5cfc14a9b027..2c1894fc3117 100644
--- a/pkgs/by-name/fc/fcp/package.nix
+++ b/pkgs/by-name/fc/fcp/package.nix
@@ -18,6 +18,10 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0f242n8w88rikg1srimdifadhggrb2r1z0g65id60ahb4bjm8a0x";
   };
 
+  patches = [
+    ./0002-trailing-semicolon-in-macro.patch
+  ];
+
   cargoPatches = [
     (fetchpatch {
       url = "https://github.com/Svetlitski/fcp/commit/1988f88be54a507b804b037cb3887fecf11bb571.patch";
