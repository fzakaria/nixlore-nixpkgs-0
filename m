From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] lib.systems.parse: avoid redefining component lists
Date: Thu, 14 May 2026 19:12:32 +0000
Message-ID: <520174.patch.6e37f410ad1a@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174/commits/6e37f410ad1a36f37ee7f8727654831c86c11d60
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 33 +++++++++++++++++----------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 4fd9497ff0a5..0a69e47972b1 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -790,6 +790,21 @@ rec {
     };
 
   mkSkeletonFromList =
+    let
+      linuxComponents = [
+        "eabi"
+        "eabihf"
+        "elf"
+        "gnu"
+      ];
+      appleComponents = [
+        "redox"
+        "mmixware"
+        "ghcjs"
+        "mingw32"
+        "uefi"
+      ];
+    in
     l:
     {
       "1" =
@@ -842,15 +857,7 @@ rec {
           thirdComponent = elemAt l 2;
         in
         # cpu-kernel-environment
-        if
-          secondComponent == "linux"
-          || elem thirdComponent [
-            "eabi"
-            "eabihf"
-            "elf"
-            "gnu"
-          ]
-        then
+        if secondComponent == "linux" || elem thirdComponent linuxComponents then
           {
             cpu = head l;
             kernel = secondComponent;
@@ -860,13 +867,7 @@ rec {
         # cpu-vendor-os
         else if
           secondComponent == "apple"
-          || elem thirdComponent [
-            "redox"
-            "mmixware"
-            "ghcjs"
-            "mingw32"
-            "uefi"
-          ]
+          || elem thirdComponent appleComponents
           || hasPrefix "freebsd" thirdComponent
           || hasPrefix "netbsd" thirdComponent
           || hasPrefix "openbsd" thirdComponent
