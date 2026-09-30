From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentaps: 0.3.1 -> 0.4.0
Date: Wed, 30 Sep 2026 22:59:57 +0000
Message-ID: <568807.patch.e246debb6846@nixpkgs.nixlore.dev>
In-Reply-To: <568807@nixpkgs.nixlore.dev>
References: <568807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568807/commits/e246debb6846ea2735b00d4d225effc73e1d0e24
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/domenkozar/agentaps/blob/v0.4.0/CHANGELOG.md

Remove the --version patch now included upstream.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ag/agentaps/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index e7f88d07a8c3..8bc3c1b79adf 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
   git,
   pkg-config,
   makeWrapper,
@@ -18,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agentaps";
-  version = "0.3.1";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -26,19 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "domenkozar";
     repo = "agentaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pHESE5ML5zeDylz07t8k1jJop/IGyIhTTffPN4dWrY0=";
+    hash = "sha256-/DIcohzFT0Rm6alPhBnuvJuKh6lAHwDkZJ3jwUCyDZA=";
   };
 
-  cargoHash = "sha256-ko+ytnpQGLIA41+aurIcY5Rp0Aemf7Z4PFC5GdLFLvw=";
-
-  patches = [
-    # Add --version support until the next release.
-    (fetchpatch {
-      url = "https://github.com/domenkozar/agentaps/commit/1665c2792929226d675d427e0eef42cd3ede7a71.patch";
-      hash = "sha256-+wL5G6Ln9uuWxt2fRW2QPbD54Zif51hGxcNAC3Q3f84=";
-      includes = [ "src/main.rs" ];
-    })
-  ];
+  cargoHash = "sha256-R2VPjxwElvLPbikwuxILwV7ShSOy3mJjqinaK8dNipk=";
 
   nativeBuildInputs = [
     makeWrapper
