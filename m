From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] sequoia-wot: modernize
Date: Sat, 05 Dec 2026 22:12:36 +0000
Message-ID: <598119.patch.1061b82b5cf9@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/1061b82b5cf997889dcbf471fbcf57ea9930bbbb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index d46f7eaf99d2..4a54f77dd3df 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   aws-lc,
   installShellFiles,
+  nix-update-script,
   pkg-config,
   nettle,
   openssl,
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # upstream has no crypto-openssl feature
   cargoPatches = [ ./openssl-backend.patch ];
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
@@ -84,6 +87,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       target/*/release/build/sequoia-wot-*/out/sq-wot-path.1
   '';
 
+  passthru.updateScript = nix-update-script {
+    # skip -pqc pre-release tags
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Rust CLI tool for authenticating bindings and exploring a web of trust";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-wot";
