From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydra-check: drop x86_64-darwin patch
Date: Fri, 22 Aug 2025 13:51:01 +0000
Message-ID: <435888.patch.3a7a71082278@nixpkgs.nixlore.dev>
In-Reply-To: <435888@nixpkgs.nixlore.dev>
References: <435888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435888/commits/3a7a71082278150574d567e2092ed3b48a6e42a1
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rust 1.89 is merged into master we can revert the redundant patch.

This reverts commit 87f679dc0a945d8664ffa34bdda7b8147b7e2656.
---
 .../hy/hydra-check/fix-cargo-1_88-reqwest.patch   | 15 ---------------
 pkgs/by-name/hy/hydra-check/package.nix           |  9 ---------
 2 files changed, 24 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hydra-check/fix-cargo-1_88-reqwest.patch

diff --git a/pkgs/by-name/hy/hydra-check/fix-cargo-1_88-reqwest.patch b/pkgs/by-name/hy/hydra-check/fix-cargo-1_88-reqwest.patch
deleted file mode 100644
index 5e551621e757..000000000000
--- a/pkgs/by-name/hy/hydra-check/fix-cargo-1_88-reqwest.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/Cargo.toml b/Cargo.toml
-index bb8d370..7c5b7ac 100644
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -35,6 +35,10 @@ anyhow = "1.0.89"
- insta.opt-level = 3
- similar.opt-level = 3
- 
-+# work around https://github.com/NixOS/nixpkgs/issues/427072
-+[profile.release.package.hyper]
-+opt-level = 0
-+
- [lints.clippy]
- pedantic = { level = "warn", priority = -1 }
- cargo = { level = "warn", priority = -1 }
diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
index d5ae2cdbc7c8..494007bbecf5 100644
--- a/pkgs/by-name/hy/hydra-check/package.nix
+++ b/pkgs/by-name/hy/hydra-check/package.nix
@@ -25,15 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   cargoHash = "sha256-G9M+1OWp2jlDeSDFagH/YOCdxGQbcru1KFyKEUcMe7g=";
 
-  patches =
-    lib.optional (stdenv.hostPlatform.system == "x86_64-darwin")
-      # work around rust 1.88 compiler / linker bug for x86_64-darwin. This is
-      # applied conditionally because it will introduce a performance penalty on
-      # other host platforms. NOTE: Please check the patch applies if you update
-      # the package on a different platform (e.g x86_64-linux).
-      # see: https://github.com/NixOS/nixpkgs/issues/427072
-      ./fix-cargo-1_88-reqwest.patch;
-
   nativeBuildInputs = [
     pkg-config
     installShellFiles
