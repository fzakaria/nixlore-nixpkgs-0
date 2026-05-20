From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib.fetchers: inherit commonH lib functions into global scope
Date: Wed, 20 May 2026 02:11:26 +0000
Message-ID: <522121.patch.e4d668e9641b@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/e4d668e9641bd830b8072f3c66364660e27da5e3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 7a8174141be6..87fc211676c2 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -3,7 +3,7 @@
 let
   commonH = hashTypes: rec {
     hashNames = [ "hash" ] ++ hashTypes;
-    hashSet = lib.genAttrs hashNames (lib.const { });
+    hashSet = genAttrs hashNames (const { });
   };
 
   fakeH = {
@@ -21,11 +21,12 @@ let
   inherit (lib.attrsets)
     attrsToList
     intersectAttrs
+    genAttrs
     removeAttrs
     optionalAttrs
     ;
 
-  inherit (lib.trivial) functionArgs setFunctionArgs;
+  inherit (lib.trivial) const functionArgs setFunctionArgs;
 in
 rec {
 
