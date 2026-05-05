From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex-acp: co-build codex in passthru tests
Date: Tue, 05 May 2026 08:34:11 +0000
Message-ID: <516784.patch.22c748eb7153@nixpkgs.nixlore.dev>
In-Reply-To: <516784@nixpkgs.nixlore.dev>
References: <516784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516784/commits/22c748eb7153abeeb04daf6a0c89547ac89c4267
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-acp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 3d622c372f75..65307e9cbb8d 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   callPackage,
+  codex,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
@@ -62,7 +63,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false;
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests.codex = codex;
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "An ACP-compatible coding agent powered by Codex";
