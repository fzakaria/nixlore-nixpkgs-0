From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topgrade: use system aws-lc
Date: Sun, 08 Nov 2026 17:43:07 +0000
Message-ID: <585019.patch.db0668ef2a47@nixpkgs.nixlore.dev>
In-Reply-To: <585019@nixpkgs.nixlore.dev>
References: <585019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585019/commits/db0668ef2a475b04995825ae3072af770d38d195
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook sets AWS_LC_SYS_USE_SYSTEM=1, so aws-lc-sys links a
system AWS-LC instead of the copy it vendors. The defaultCrateOverrides
entry does not apply here: crateOverrides only feeds buildRustCrate, not
buildRustPackage.

Tracking issue: https://github.com/NixOS/nixpkgs/issues/570938
Origin: https://github.com/NixOS/nixpkgs/pull/537108
Assisted-by: OpenCode:qwen3.8-flash
---
 pkgs/by-name/to/topgrade/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/to/topgrade/package.nix b/pkgs/by-name/to/topgrade/package.nix
index 4e611c8fc708..31e601d35ca2 100644
--- a/pkgs/by-name/to/topgrade/package.nix
+++ b/pkgs/by-name/to/topgrade/package.nix
@@ -1,7 +1,9 @@
 {
   stdenv,
   lib,
+  aws-lc,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
   installShellFiles,
 }:
@@ -21,6 +23,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
   ];
 
   env.NIX_CFLAGS_COMPILE = toString (
