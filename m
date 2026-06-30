From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] pnpm_12: fix forced system deps
Date: Tue, 30 Jun 2026 15:52:43 +0000
Message-ID: <537108.patch.2e394bfdf2ad@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/2e394bfdf2add6ce03e9af0dfba203c17dd03350
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic-rust.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index d7379ed8cf31..ec9d2aa9a43e 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -3,6 +3,9 @@
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
+  pkg-config,
+  aws-lc,
+  sqlite,
   nodejs-slim,
   rustPlatform,
   stdenv,
@@ -32,6 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
   ];
 
   postPatch = ''
