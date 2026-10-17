From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] squawk: enable structuredAttrs
Date: Sat, 17 Oct 2026 15:07:28 +0000
Message-ID: <575297.patch.a6c0cd083f94@nixpkgs.nixlore.dev>
In-Reply-To: <575297@nixpkgs.nixlore.dev>
References: <575297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575297/commits/a6c0cd083f9436de4533b5b688089a191f878b5f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
index 91ac896e0698..69d9b47058fe 100644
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
