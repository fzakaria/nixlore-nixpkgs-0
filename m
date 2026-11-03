From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squawk: enable structuredAttrs
Date: Tue, 03 Nov 2026 07:07:22 +0000
Message-ID: <582563.patch.eb2a2adb4ab8@nixpkgs.nixlore.dev>
In-Reply-To: <582563@nixpkgs.nixlore.dev>
References: <582563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582563/commits/eb2a2adb4ab8d7fd7679d928725782c4107a89ac
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
index 9b5f8468af6f..7417b3c39b2d 100644
--- a/pkgs/by-name/sq/squawk/package.nix
+++ b/pkgs/by-name/sq/squawk/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "squawk";
   version = "2.70.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "sbdchd";
     repo = "squawk";
@@ -43,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   cargoBuildFlags = [
-    "-p squawk"
+    "--package=squawk"
   ];
 
   meta = {
