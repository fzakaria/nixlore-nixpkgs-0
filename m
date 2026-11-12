From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cert-x-gen: 1.1.1 -> 1.8.0
Date: Thu, 12 Nov 2026 17:52:26 +0000
Message-ID: <587281.patch.8ec5d789e70e@nixpkgs.nixlore.dev>
In-Reply-To: <587281@nixpkgs.nixlore.dev>
References: <587281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587281/commits/8ec5d789e70e7bd3756ada2442db46053862f420
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Bugb-Technologies/cert-x-gen/blob/v1.8.0/CHANGELOG.md

Cause: cargoSetupHook sets LIBGIT2_NO_VENDOR=1 since #537108, but libgit2-sys 0.16 in 1.1.1 needs libgit2 1.7 while nixpkgs has 1.9, so the build aborts.

Fix: Update to 1.8.0, which uses libgit2-sys 0.18 and builds against the system libgit2. The release also needs aws-lc. Shell templates are run through a hardcoded /bin/bash, which does not exist on NixOS, so point it at bash from the store. That also makes the test suite pass: its fixtures need patched shebangs, python3, nodejs, procps and CA certificates, and the empty RUST_LOG exported by the build hooks must be unset.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ce/cert-x-gen/package.nix | 32 ++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/cert-x-gen/package.nix b/pkgs/by-name/ce/cert-x-gen/package.nix
index f34bbbe46596..ab2ecb922add 100644
--- a/pkgs/by-name/ce/cert-x-gen/package.nix
+++ b/pkgs/by-name/ce/cert-x-gen/package.nix
@@ -1,9 +1,15 @@
 {
   lib,
+  aws-lc,
+  bash,
+  cacert,
   fetchFromGitHub,
   libgit2,
+  nodejs,
   openssl,
   pkg-config,
+  procps,
+  python3,
   rustPlatform,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -13,29 +19,47 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cert-x-gen";
-  version = "1.1.1";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "Bugb-Technologies";
     repo = "cert-x-gen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J3VPPOvBKitgtCi5h8LcXkcfFNciMKX0q8cQ/ytXncg=";
+    hash = "sha256-fMHxpZWH4ZL1RKAuMtjm3IIN1HV2GkMJYKiR20M5feA=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ze5wLwwp2XdWQNEY+n+M6ZTYfw+QQZUR6V9/mgb32RI=";
+  postPatch = ''
+    substituteInPlace src/engine/shell/mod.rs --replace-fail /bin/bash ${lib.getExe bash}
+    patchShebangs tests/fixtures
+  '';
+
+  cargoHash = "sha256-nagrum6fJCJTqTJnb9vhxV1dtGGHglE6gcCJf7SUBI4=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    aws-lc
     libgit2
     openssl
     zlib
     zstd
   ];
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    cacert
+    nodejs
+    procps
+    python3
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+    # an empty RUST_LOG from the build hooks disables the verbosity flags
+    unset RUST_LOG
+  '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
