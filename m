From: "Ran" <jackocsmic@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: 2.27.1->3.2.0
Date: Mon, 02 Nov 2026 17:49:39 +0000
Message-ID: <582331.patch.4862863f8d5c@nixpkgs.nixlore.dev>
In-Reply-To: <582331@nixpkgs.nixlore.dev>
References: <582331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582331/commits/4862863f8d5c962955d46dace6b53dcc7d104f60
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onefetch/package.nix          | 16 +++++--------
 .../by-name/on/onefetch/zstd-pkg-config.patch | 24 -------------------
 2 files changed, 6 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/on/onefetch/zstd-pkg-config.patch

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index 812aa08ed5b9..e3b7e90b65eb 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -16,28 +16,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "onefetch";
-  version = "2.27.1";
+  version = "3.2.0";
+  # Use the system zstd library.
+  env.ZSTD_SYS_USE_PKG_CONFIG = "1";
 
   src = fetchFromGitHub {
     owner = "o2sh";
     repo = "onefetch";
     tag = finalAttrs.version;
-    hash = "sha256-aeVLlYDrX7FfZmx30k6hCcihdMUyZm7j72l540+PZJo=";
+    hash = "sha256-deGpYwdqCSYPGtM2GaecwCXCCE3wixTbdot6YwjfImk=";
   };
 
-  cargoHash = "sha256-WR8T/spHZqvwzQxwkQI81yMLBA6s6ral97rTmIW+vpg=";
-
-  cargoPatches = [
-    # enable pkg-config feature of zstd
-    ./zstd-pkg-config.patch
-  ];
+  cargoHash = "sha256-omR/5jKnjDWta1gj7e0Zha5B9IlzBdm16YJf8fOTDdk=";
 
   nativeBuildInputs = [
     cmake
     installShellFiles
     pkg-config
   ];
-
   buildInputs = [
     zstd
   ]
@@ -67,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Git repository summary on your terminal";
     homepage = "https://github.com/o2sh/onefetch";
-    changelog = "https://github.com/o2sh/onefetch/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/o2sh/onefetch/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kloenk
diff --git a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
deleted file mode 100644
index bb906332b11b..000000000000
--- a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 7f0f5c9..4eb062f 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2595,6 +2595,7 @@ dependencies = [
-  "tokei",
-  "typetag",
-  "winres",
-+ "zstd",
- ]
- 
- [[package]]
-diff --git a/Cargo.toml b/Cargo.toml
-index 99340b3..75957a3 100644
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -58,6 +58,7 @@ time = { version = "0.3.47", features = ["formatting"] }
- time-humanize = { version = "0.1.3", features = ["time"] }
- tokei = "14.0.0"
- typetag = "0.2.21"
-+zstd = { version = "*", features = ["pkg-config"] }
- 
- [dev-dependencies]
- criterion = "0.8.2"
