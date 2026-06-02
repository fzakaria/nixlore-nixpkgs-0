From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steelix: add patch for correct grammar extension on darwin
Date: Tue, 02 Jun 2026 13:45:12 +0000
Message-ID: <527139.patch.beb2ae6c1b35@nixpkgs.nixlore.dev>
In-Reply-To: <527139@nixpkgs.nixlore.dev>
References: <527139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527139/commits/beb2ae6c1b358cb32da5b9dbb8310e25f0465880
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index fdaf8740516f..f87899504ad7 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   helix,
   installShellFiles,
   lib,
@@ -18,6 +19,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-qAUODNxHM9K6CrRCFgfBcbqzRd+YHiWn9fEfmIzrohA=";
   };
 
+  # This fork is built from Helix master, whose loader expects tree-sitter
+  # grammars with the platform-native extension (`.dylib` on Darwin) since
+  # helix-editor/helix#14982. We reuse the grammars from `helix.runtime`, built
+  # from the last Helix *release*, which still names them `.so` on Darwin, so
+  # revert that commit to make the loader look for `.so`. Remove once a Helix
+  # release ships #14982 and nixpkgs' grammars switch to `.dylib`.
+  patches = [
+    (fetchpatch {
+      name = "revert-dylib-grammar-extension.patch";
+      url = "https://github.com/helix-editor/helix/commit/430914b298a32653ab1847fdfdf2177a002be04c.patch";
+      revert = true;
+      hash = "sha256-4KUFppkso4/XwNU+mGIgLvl+mJXHZWkmaguYMy8oTyI=";
+    })
+  ];
+
   cargoHash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
 
   nativeBuildInputs = [
