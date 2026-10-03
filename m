From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pnpm_12: 12.9.0 -> 12.28.0
Date: Sat, 03 Oct 2026 21:21:42 +0000
Message-ID: <569968.patch.bbe65cff2ba2@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968/commits/bbe65cff2ba2bd7da3a21d5d058bfab376453aab
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v12.9.1
https://github.com/pnpm/pnpm/releases/tag/v12.10.0
https://github.com/pnpm/pnpm/releases/tag/v12.10.1
https://github.com/pnpm/pnpm/releases/tag/v12.11.0
https://github.com/pnpm/pnpm/releases/tag/v12.11.1
https://github.com/pnpm/pnpm/releases/tag/v12.11.2
https://github.com/pnpm/pnpm/releases/tag/v12.12.0
https://github.com/pnpm/pnpm/releases/tag/v12.12.1
https://github.com/pnpm/pnpm/releases/tag/v12.13.0
https://github.com/pnpm/pnpm/releases/tag/v12.14.0
https://github.com/pnpm/pnpm/releases/tag/v12.15.0
https://github.com/pnpm/pnpm/releases/tag/v12.16.0
https://github.com/pnpm/pnpm/releases/tag/v12.17.0
https://github.com/pnpm/pnpm/releases/tag/v12.18.0
https://github.com/pnpm/pnpm/releases/tag/v12.19.0
https://github.com/pnpm/pnpm/releases/tag/v12.20.0
https://github.com/pnpm/pnpm/releases/tag/v12.21.0
https://github.com/pnpm/pnpm/releases/tag/v12.22.0
https://github.com/pnpm/pnpm/releases/tag/v12.23.0
https://github.com/pnpm/pnpm/releases/tag/v12.24.0
https://github.com/pnpm/pnpm/releases/tag/v12.25.0
https://github.com/pnpm/pnpm/releases/tag/v12.25.1
https://github.com/pnpm/pnpm/releases/tag/v12.26.0
https://github.com/pnpm/pnpm/releases/tag/v12.27.0
https://github.com/pnpm/pnpm/releases/tag/v12.28.0

12.15.0 introduced a breaking change to the package index. I have opted
to undo what it is now doing for now. In the future we should probably
just accept it using a new fetcher version.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/fetch-pnpm-deps/default.nix          |  7 +++
 .../tools/pnpm/12-bump-webpki.patch           | 44 -------------------
 pkgs/development/tools/pnpm/default.nix       |  9 ++--
 pkgs/development/tools/pnpm/generic-rust.nix  |  2 +
 4 files changed, 12 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/tools/pnpm/12-bump-webpki.patch

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index a805e17f7465..f46bbd9ea919 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -193,6 +193,13 @@ in
 
             if [ -f "$storePath/v11/index.db" ]; then
               pnpm-fixup-state-db "$storePath/v11";
+              # pnpm 12.15 introduced pinning packages using other hashes? This
+              # breaks reproducibility across versions, so let's drop it for
+              # now. See
+              # https://github.com/pnpm/pnpm/commit/7b0d6873a68ff10862e1f0fa03c728af4bc7b56a
+              # TODO: Next time we introduce a new fetcher version, this should
+              # probably be skipped?
+              sqlite3 "$storePath/v11/index.db" "DROP TABLE IF EXISTS package_index_alias"
               # Dump the SQLite database to a SQL text file for reproducibility.
               # SQLite's binary format is non-deterministic (version-valid-for number, etc),
               # so we store the logical contents as SQL statements and reconstruct during build.
diff --git a/pkgs/development/tools/pnpm/12-bump-webpki.patch b/pkgs/development/tools/pnpm/12-bump-webpki.patch
deleted file mode 100644
index efaf382b5225..000000000000
--- a/pkgs/development/tools/pnpm/12-bump-webpki.patch
+++ /dev/null
@@ -1,44 +0,0 @@
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -7702,9 +7702,9 @@
- 
- [[package]]
- name = "rustls-webpki"
--version = "0.103.15"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "aws-lc-rs",
-  "ring",
-@@ -9859,9 +9859,9 @@
- 
- [[package]]
- name = "webpki-root-certs"
--version = "1.0.9"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b96554aa2acc8ccdb7e1c9a58a7a68dd5d13bccc69cd124cb09406db612a1c9b"
-+checksum = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
- dependencies = [
-  "rustls-pki-types",
- ]
-@@ -9872,14 +9872,14 @@
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
- dependencies = [
-- "webpki-roots 1.0.8",
-+ "webpki-roots 1.0.10",
- ]
- 
- [[package]]
- name = "webpki-roots"
--version = "1.0.8"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "bf85cb06032201fa7c6f829d7db5a7e5aa45bcc0655327713065f6f0576731bf"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 81a68c128aa4..245736757ed0 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,12 +53,9 @@ let
       hash = "sha256-KRC2QNZQT2gqEbSzvKlmj/gS1B3XojzRWWlExEIU23E=";
     };
     "12" = {
-      version = "12.9.0";
-      srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
-      cargoHash = "sha256-Kyow1HuClzc8qBh1GUUaboOB28ut321hUNVSzctyKEE=";
-      # webpki-root-certs 1.0.10 removes emSign ECC Root CA - G3.
-      # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
-      cargoPatches = [ ./12-bump-webpki.patch ];
+      version = "12.28.0";
+      srcHash = "sha256-EgKdmqkT0LPXb5rN8NGMTZiWjwNFoT88OBIyYFcVaWU=";
+      cargoHash = "sha256-kETnyord1O/8WZS09HP40FamYSJGJxBmY7uGIBfHJaU=";
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index ce0df00121f0..16c749aae8a8 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -12,6 +12,7 @@
   testers,
   tests,
   writeScript,
+  zstd,
 
   version,
   srcHash,
@@ -42,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     sqlite
+    zstd
   ];
 
   postPatch = ''
