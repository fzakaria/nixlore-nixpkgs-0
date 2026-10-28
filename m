From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuc: enable structuredAttrs
Date: Wed, 28 Oct 2026 11:55:02 +0000
Message-ID: <580023.patch.92e4a8813f6b@nixpkgs.nixlore.dev>
In-Reply-To: <580023@nixpkgs.nixlore.dev>
References: <580023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580023/commits/92e4a8813f6b21e7e46657581cdbdf810a1d4c36
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fuc/package.nix b/pkgs/by-name/fu/fuc/package.nix
index e6859fdaa5e5..392a50d0d048 100644
--- a/pkgs/by-name/fu/fuc/package.nix
+++ b/pkgs/by-name/fu/fuc/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fuc";
   version = "3.2.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "SUPERCILEX";
     repo = "fuc";
@@ -23,8 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     "--workspace"
-    "--bin cpz"
-    "--bin rmz"
+    "--bin=cpz"
+    "--bin=rmz"
   ];
 
   nativeCheckInputs = [
