From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emmylua-{ls,check,doc-cli}: enable `__structuredAttrs` and `strictDeps`
Date: Sun, 10 May 2026 19:14:53 +0000
Message-ID: <518810.patch.8c677afa8874@nixpkgs.nixlore.dev>
In-Reply-To: <518810@nixpkgs.nixlore.dev>
References: <518810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518810/commits/8c677afa8874287bf9a494aea0dccc492cb4e99d
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmylua-check/package.nix   | 3 +++
 pkgs/by-name/em/emmylua-doc-cli/package.nix | 3 +++
 pkgs/by-name/em/emmylua-ls/package.nix      | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/em/emmylua-check/package.nix b/pkgs/by-name/em/emmylua-check/package.nix
index 7cb9f6c45f8d..a9158839db4a 100644
--- a/pkgs/by-name/em/emmylua-check/package.nix
+++ b/pkgs/by-name/em/emmylua-check/package.nix
@@ -11,6 +11,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emmylua_check";
   inherit (emmylua-ls) version src cargoHash;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/by-name/em/emmylua-doc-cli/package.nix b/pkgs/by-name/em/emmylua-doc-cli/package.nix
index 6d5fb6330410..434a6e6e84fd 100644
--- a/pkgs/by-name/em/emmylua-doc-cli/package.nix
+++ b/pkgs/by-name/em/emmylua-doc-cli/package.nix
@@ -8,6 +8,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emmylua_doc_cli";
   inherit (emmylua-ls) version src cargoHash;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   buildAndTestSubdir = "crates/emmylua_doc_cli";
 
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/em/emmylua-ls/package.nix b/pkgs/by-name/em/emmylua-ls/package.nix
index 5131d9a50c54..fcd013c859a5 100644
--- a/pkgs/by-name/em/emmylua-ls/package.nix
+++ b/pkgs/by-name/em/emmylua-ls/package.nix
@@ -18,6 +18,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Zj5nLeTH/4sVElYP+erg6bSTX8jFqF7sqiXfaMam8pE=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
