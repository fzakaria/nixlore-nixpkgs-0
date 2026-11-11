From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soju: enable structuredAttrs
Date: Wed, 11 Nov 2026 10:11:26 +0000
Message-ID: <586663.patch.1177c1938fc8@nixpkgs.nixlore.dev>
In-Reply-To: <586663@nixpkgs.nixlore.dev>
References: <586663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586663/commits/1177c1938fc8ecd2ccc42bd92f42a193b1002494
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soju/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soju/package.nix b/pkgs/by-name/so/soju/package.nix
index 2e10d75e20ab..ee4ffe88411e 100644
--- a/pkgs/by-name/so/soju/package.nix
+++ b/pkgs/by-name/so/soju/package.nix
@@ -14,6 +14,8 @@ buildGoModule (finalAttrs: {
   pname = "soju";
   version = "0.11.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "emersion";
     repo = "soju";
@@ -47,7 +49,7 @@ buildGoModule (finalAttrs: {
   '';
 
   checkFlags = [
-    "-skip TestPostgresMigrations"
+    "-skip=TestPostgresMigrations"
   ];
 
   postInstall = ''
