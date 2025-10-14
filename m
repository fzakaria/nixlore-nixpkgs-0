From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: 4.0.1 -> 4.0.2
Date: Tue, 14 Oct 2025 17:53:22 +0000
Message-ID: <452011.patch.dffab2c738d9@nixpkgs.nixlore.dev>
In-Reply-To: <452011@nixpkgs.nixlore.dev>
References: <452011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452011/commits/dffab2c738d994f779fe6201f9615542a52275a9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 29c6acb14aae..0a9c77633acf 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcevcdec";
-  version = "4.0.1";
+  version = "4.0.2";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "v-novaltd";
     repo = "LCEVCdec";
     tag = finalAttrs.version;
-    hash = "sha256-azY4xle2wwopT9qEHa4+nXPkGzscWz9tYof1qN7Nw8c=";
+    hash = "sha256-NbaU543M+xCF5OmMKwE6jK0F5USlpp/Jaw6g3qz+iN4=";
   };
 
   postPatch = ''
@@ -34,8 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "args.git_version" '"${finalAttrs.version}"' \
       --replace-fail "args.git_hash" '"${finalAttrs.src.rev}"' \
       --replace-fail "args.git_date" '"1970-01-01"'
-    substituteInPlace cmake/templates/lcevc_dec.pc.in \
-      --replace-fail "@GIT_SHORT_VERSION@" "${finalAttrs.version}"
   '';
 
   env = {
