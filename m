From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] pkgs/fetchgithub: inline xor
Date: Tue, 17 Nov 2026 00:17:55 +0000
Message-ID: <589252.patch.fefd580996d3@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/fefd580996d3ae52782fdbd80850891bbcfa1a56
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Function call that barely helps readability.
---
 pkgs/build-support/fetchgithub/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index aaa9ebe11cd2..b53f291943aa 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -16,7 +16,6 @@ let
     revOrTag
     setFunctionArgs
     unsafeGetAttrPos
-    xor
     ;
 
   removedPassthruBaseNames = [
@@ -86,10 +85,9 @@ decorate (
     ... # For hash agility and additional fetchgit arguments
   }@args:
 
-  assert (
-    xor (tag == null) (rev == null)
-    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
-  );
+  assert
+    (tag == null) != (rev == null)
+    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both).";
 
   let
     useFetchGit =
