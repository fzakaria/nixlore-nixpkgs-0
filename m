From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftpman: 1.2.2 -> 2.1.0
Date: Sat, 16 Aug 2025 17:08:24 +0000
Message-ID: <434270.patch.820a91c81823@nixpkgs.nixlore.dev>
In-Reply-To: <434270@nixpkgs.nixlore.dev>
References: <434270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434270/commits/820a91c81823bb0c6f0149303b5842e138a1b66b
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  3 +++
 pkgs/by-name/sf/sftpman/package.nix  | 37 ++++++++++++++--------------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 145185bdf26e..bc2d0b0449b8 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -115,6 +115,9 @@
 
 - `fetchgit`: Add `rootDir` argument to limit the resulting source to one subdirectory of the whole Git repository. Corresponding `--root-dir` option added to `nix-prefetch-git`.
 
+- `sftpman` has been updated to version 2, a rewrite in Rust which is mostly backward compatible but does include some changes to the CLI.
+  For more information, [check the project's README](https://github.com/spantaleev/sftpman-rs#is-sftpman-v2-compatible-with-sftpman-v1).
+
 - The `clickhouse` package now track the stable upstream version per [upstream's
   recommendation](https://clickhouse.com/docs/faq/operations/production). Users
   can continue to use the `clickhouse-lts` package if desired.
diff --git a/pkgs/by-name/sf/sftpman/package.nix b/pkgs/by-name/sf/sftpman/package.nix
index db9b5143c296..be66f44fe6c4 100644
--- a/pkgs/by-name/sf/sftpman/package.nix
+++ b/pkgs/by-name/sf/sftpman/package.nix
@@ -1,35 +1,34 @@
 {
   lib,
-  python3Packages,
   fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
 }:
 
-python3Packages.buildPythonApplication rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sftpman";
-  version = "1.2.2";
-  pyproject = true;
+  version = "2.1.0";
+
+  passthru.updateScript = nix-update-script { };
 
   src = fetchFromGitHub {
     owner = "spantaleev";
-    repo = "sftpman";
-    rev = version;
-    hash = "sha256-YxqN4+u0nYUWehbyRhjddIo2sythH3E0fiPSyrUlWhM=";
+    repo = "sftpman-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6IhMBnp951mKfG054svFTezf3fpOEMJusRj45qVThmA=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
-
-  checkPhase = ''
-    $out/bin/sftpman help
-  '';
-
-  pythonImportsCheck = [ "sftpman" ];
+  cargoHash = "sha256-TltizTFKrMvHNQcSoow9fuNLy6appYq9Y4LicEQrfRE=";
 
   meta = with lib; {
-    homepage = "https://github.com/spantaleev/sftpman";
+    homepage = "https://github.com/spantaleev/sftpman-rs";
     description = "Application that handles sshfs/sftp file systems mounting";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ contrun ];
+    license = licenses.agpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      contrun
+      fugi
+    ];
     mainProgram = "sftpman";
   };
-}
+})
