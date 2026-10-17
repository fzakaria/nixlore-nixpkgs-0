From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] proto: enable structuredAttrs
Date: Sat, 17 Oct 2026 15:07:26 +0000
Message-ID: <575297.patch.5d54cb10b52a@nixpkgs.nixlore.dev>
In-Reply-To: <575297@nixpkgs.nixlore.dev>
References: <575297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575297/commits/5d54cb10b52abd4ae4661aba1768ceff1cfd8808
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proto/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
index 8603a83ec9c4..2b3b554b167f 100644
--- a/pkgs/by-name/pr/proto/package.nix
+++ b/pkgs/by-name/pr/proto/package.nix
@@ -14,6 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proto";
   version = "0.64.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "proto";
@@ -38,8 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests requires network access
   doCheck = false;
   cargoBuildFlags = [
-    "--bin proto"
-    "--bin proto-shim"
+    "--bin=proto"
+    "--bin=proto-shim"
   ];
 
   postInstall = ''
