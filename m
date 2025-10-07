From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] languageMachines: add timblserver as reverse dependency test
Date: Tue, 07 Oct 2025 19:29:43 +0000
Message-ID: <449618.patch.fcae78213f45@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/fcae78213f45f4dbf5c61d6d2929d47e0298b5b6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticcutils/package.nix | 3 ++-
 pkgs/by-name/ti/timbl/package.nix     | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/ticcutils/package.nix b/pkgs/by-name/ti/ticcutils/package.nix
index e837355fc53a..341ea6fe6a4b 100644
--- a/pkgs/by-name/ti/ticcutils/package.nix
+++ b/pkgs/by-name/ti/ticcutils/package.nix
@@ -12,6 +12,7 @@
   bzip2,
   libtar,
   frog,
+  timblserver,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
         Reverse dependencies. Does not respect overrides.
       */
       reverseDependencies = lib.recurseIntoAttrs {
-        inherit frog;
+        inherit frog timblserver;
       };
     };
   };
diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
index 0322dff165d9..5caf814cb190 100644
--- a/pkgs/by-name/ti/timbl/package.nix
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -12,6 +12,7 @@
   libtar,
   ticcutils,
   frog,
+  timblserver,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
         Reverse dependencies. Does not respect overrides.
       */
       reverseDependencies = lib.recurseIntoAttrs {
-        inherit frog;
+        inherit frog timblserver;
       };
     };
   };
