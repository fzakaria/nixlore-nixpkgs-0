From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nushell: bump webpki-roots to 1.0.10 and rustls-webpki to 0.103.16
Date: Tue, 20 Oct 2026 19:16:20 +0000
Message-ID: <576512.patch.f25a239fa4cb@nixpkgs.nixlore.dev>
In-Reply-To: <576512@nixpkgs.nixlore.dev>
References: <576512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576512/commits/f25a239fa4cb9b0ebe64b35cca7b72695e86aa04
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eMudhra and Sectigo revoked eight eMudhra intermediates on 2026-10-18.
webpki-roots 1.0.10 removes emSign ECC Root CA - G3.
rustls-webpki 0.103.16 rejects the eight revoked intermediates.
nushell still links webpki-roots through ureq, so keep that list current.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/nu/nushell/bump-webpki.patch | 31 +++++++++++++++++++++++
 pkgs/by-name/nu/nushell/package.nix       |  8 +++++-
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/nu/nushell/bump-webpki.patch

diff --git a/pkgs/by-name/nu/nushell/bump-webpki.patch b/pkgs/by-name/nu/nushell/bump-webpki.patch
new file mode 100644
index 000000000000..7d6bfec979e3
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/bump-webpki.patch
@@ -0,0 +1,31 @@
+    Updating crates.io index
+     Locking 2 packages to latest Rust 1.96.1 compatible versions
+    Updating rustls-webpki v0.103.15 -> v0.103.16
+    Updating webpki-roots v1.0.9 -> v1.0.10
+note: pass `--verbose` to see 298 unchanged dependencies behind latest
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -8247,9 +8247,9 @@
+ 
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.15"
++version = "0.103.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
+ dependencies = [
+  "aws-lc-rs",
+  "ring",
+@@ -10489,9 +10489,9 @@
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.9"
++version = "1.0.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
++checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
+ dependencies = [
+  "rustls-pki-types",
+ ]
diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index b7574d9f3865..9e427b6d32d4 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -39,7 +39,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./version-check-system-roots.patch
   ];
 
-  cargoHash = "sha256-+81FRwTlR5NSJuoaH7KCK6Qy1DiU5/JKNqfaAhZmMes=";
+  cargoPatches = [
+    # webpki-roots 1.0.10 removes emSign ECC Root CA - G3.
+    # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
+    ./bump-webpki.patch
+  ];
+
+  cargoHash = "sha256-FBBC70/tk9/maqUgIg7BSHY2UuxHYD6CRlwW/wRMijk=";
 
   nativeBuildInputs = [
     pkg-config
