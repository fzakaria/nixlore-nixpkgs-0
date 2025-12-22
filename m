From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcp: fix build
Date: Mon, 22 Dec 2025 03:01:16 +0000
Message-ID: <473152.patch.7409f8b8b47a@nixpkgs.nixlore.dev>
In-Reply-To: <473152@nixpkgs.nixlore.dev>
References: <473152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473152/commits/7409f8b8b47a25d513196204e02e81734c9928e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was caused by a trailing semicolon in a macro used as
expressions, which would be rejected by future Rust compilers.

Closes #471144

(cherry picked from commit 637008b3e415b004720fc5c16d7f7aabae81aaa7)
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
