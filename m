From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] typedb-console: refresh stale Cargo.lock via patch file
Date: Sat, 19 Sep 2026 23:13:11 +0000
Message-ID: <565068.patch.065dbc51e0c4@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/065dbc51e0c478f782f13b167800937b48eec26a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ty/typedb-console/lock-refresh.patch      | 89 +++++++++++++++++++
 pkgs/by-name/ty/typedb-console/package.nix    | 12 +--
 2 files changed, 93 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ty/typedb-console/lock-refresh.patch

diff --git a/pkgs/by-name/ty/typedb-console/lock-refresh.patch b/pkgs/by-name/ty/typedb-console/lock-refresh.patch
new file mode 100644
index 000000000000..49f43ba5256f
--- /dev/null
+++ b/pkgs/by-name/ty/typedb-console/lock-refresh.patch
@@ -0,0 +1,89 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 2655277..d432b49 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -71,7 +71,7 @@ version = "1.1.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
+ dependencies = [
+- "windows-sys 0.61.2",
++ "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+@@ -82,7 +82,7 @@ checksum = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
+ dependencies = [
+  "anstyle",
+  "once_cell_polyfill",
+- "windows-sys 0.61.2",
++ "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+@@ -717,7 +717,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
+ dependencies = [
+  "libc",
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -1544,7 +1544,7 @@ version = "0.50.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7957b9740744892f114936ab4a57b3f487491bbeafaf8083688b16841a4240e5"
+ dependencies = [
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -2372,7 +2372,7 @@ dependencies = [
+  "errno",
+  "libc",
+  "linux-raw-sys",
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -2731,7 +2731,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "3a766e1110788c36f4fa1c2b71b387a7815aa65f88ce0229841826633d93723e"
+ dependencies = [
+  "libc",
+- "windows-sys 0.61.2",
++ "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+@@ -2811,10 +2811,10 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
+ dependencies = [
+  "fastrand",
+- "getrandom 0.4.2",
++ "getrandom 0.3.4",
+  "once_cell",
+  "rustix",
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -2824,7 +2824,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
+ dependencies = [
+  "rustix",
+- "windows-sys 0.61.2",
++ "windows-sys 0.59.0",
+ ]
+ 
+ [[package]]
+@@ -3209,7 +3209,7 @@ dependencies = [
+ [[package]]
+ name = "typedb-driver"
+ version = "0.0.0"
+-source = "git+https://github.com/typedb/typedb-driver?tag=3.12.0#39db6731ba004c8c959cdb3b69a0f05a10793235"
++source = "git+https://github.com/typedb/typedb-driver?tag=3.12.3#f487d961884010ff305d4395c41e80fa620251c6"
+ dependencies = [
+  "async-std",
+  "chrono",
diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index 19875dc64f87..d87c1e65a749 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -22,14 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
   # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
-  # on the pristine tag. This is the same one-line refresh as upstream PR
-  # <typedb-tools lock refresh>; drop it once a release tag carries a
-  # current lock.
-  postPatch = ''
-    substituteInPlace Cargo.lock \
-      --replace-fail 'git+https://github.com/typedb/typedb-driver?tag=3.12.0#39db6731ba004c8c959cdb3b69a0f05a10793235' \
-      'git+https://github.com/typedb/typedb-driver?tag=3.12.3#f487d961884010ff305d4395c41e80fa620251c6'
-  '';
+  # on the pristine tag. Refresh it with the canonical `cargo update`
+  # resolution (same change as typedb/typedb-tools#372); drop the patch
+  # once a release tag carries a current lock.
+  patches = [ ./lock-refresh.patch ];
 
   # This package ships the Console only (the task's "client"): the sibling
   # loader and typeql-check binaries stay in their own future packages.
