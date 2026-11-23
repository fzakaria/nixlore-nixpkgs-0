From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] seaweedfs: update script for Rust components
Date: Mon, 23 Nov 2026 13:48:41 +0000
Message-ID: <592132.patch.4dc2afd61453@nixpkgs.nixlore.dev>
In-Reply-To: <592132@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132/commits/4dc2afd614537c8d9a3f26e57d67a86b0d1bc584
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index 403ee4c15dd6..d1937e294b00 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -3,7 +3,8 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
-  nix-update-script,
+  nix-update,
+  writeShellScript,
   stdenv,
   versionCheckHook,
 }:
@@ -75,7 +76,13 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = writeShellScript "update-seaweedfs" ''
+    set -euo pipefail
+    ${lib.getExe nix-update} "$@" seaweedfs
+    ${lib.getExe nix-update} --version=skip --no-src seaweedfs-volume
+    ${lib.getExe nix-update} --version=skip --no-src seaweedfs-worker
+    ${lib.getExe nix-update} --version=skip --no-src seaweedfs-vector
+  '';
 
   meta = {
     description = "Simple and highly scalable distributed file system";
