From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fh: 0.1.27 -> 0.1.28
Date: Sun, 22 Nov 2026 06:46:08 +0000
Message-ID: <591612.patch.e969cbf4f71d@nixpkgs.nixlore.dev>
In-Reply-To: <591612@nixpkgs.nixlore.dev>
References: <591612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591612/commits/e969cbf4f71d86d5276cebc88abce7d09a985f13
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/fh/fh/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fh/fh/package.nix b/pkgs/by-name/fh/fh/package.nix
index 87cd65c52d07..c1af7b367faf 100644
--- a/pkgs/by-name/fh/fh/package.nix
+++ b/pkgs/by-name/fh/fh/package.nix
@@ -3,32 +3,40 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  aws-lc,
   stdenv,
   gcc,
   cacert,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "fh";
-  version = "0.1.27";
+  version = "0.1.28";
 
   src = fetchFromGitHub {
     owner = "DeterminateSystems";
     repo = "fh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EUCV7/J9wJRroCGW5JqonFJIqcvJEBAwB7l3eWYxiSk=";
+    hash = "sha256-AhWJPz50o+vlZiMbUr/0wcCsgHDfZjjrQGgyQzhjKBw=";
   };
 
-  cargoHash = "sha256-HOQqUNd0I85lAD6YVWT9baEj31JpjIgq9Ujfn4ys/3o=";
+  cargoHash = "sha256-JQ/AGfikMUYskRPyyo0AD2CD6jJ6eqPkgh6gyKRcfnw=";
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
   checkInputs = [ cacert ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     gcc.cc.lib
   ];
 
