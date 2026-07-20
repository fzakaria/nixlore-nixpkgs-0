From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] lib/filesystem: partially apply hasSuffix and removeSuffix
Date: Mon, 20 Jul 2026 14:35:18 +0000
Message-ID: <543869.patch.a654c536fc08@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/a654c536fc08bc22aeea98457a273bfc38863c51
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 9f05c05eb7cd..47ca72543ca6 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -375,6 +375,8 @@ in
         recurseIntoAttrs
         removeSuffix
         ;
+      isNixFile = hasSuffix ".nix";
+      removeNixSuffix = removeSuffix ".nix";
 
       # Generate an attrset corresponding to a given directory.
       # This function is outside `packagesFromDirectoryRecursive`'s lambda expression,
@@ -397,10 +399,10 @@ in
                 }
               );
             }
-          else if type == "regular" && hasSuffix ".nix" name then
+          else if type == "regular" && isNixFile name then
             {
               # call .nix files
-              "${removeSuffix ".nix" name}" = callPackage path { };
+              "${removeNixSuffix name}" = callPackage path { };
             }
           else if type == "regular" then
             {
