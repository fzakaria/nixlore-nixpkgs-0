From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] cygwin: fix bootstrap on non-cross
Date: Tue, 30 Sep 2025 16:24:38 +0000
Message-ID: <447520.patch.1a7850db15c3@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/1a7850db15c341c28a827ecca4b698a912f0abec
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cygwin/newlib-cygwin/default.nix          | 20 ++++++++++++++++++-
 pkgs/os-specific/cygwin/w32api/default.nix    | 20 ++++++++++++++++++-
 2 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index f9fef7af0e5a..22296637442e 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -11,11 +11,29 @@
   perl,
   w32api,
   w32api-headers,
+  newlib-cygwin-headers,
 
   headersOnly ? false,
 }:
 
-(if headersOnly then stdenvNoCC else stdenvNoLibc).mkDerivation (
+let
+  stdenv =
+    let
+      bintools = stdenvNoLibc.cc.bintools.override {
+        libc = newlib-cygwin-headers;
+        noLibc = false;
+      };
+    in
+    stdenvNoLibc.override {
+      cc = stdenvNoLibc.cc.override {
+        libc = newlib-cygwin-headers;
+        noLibc = false;
+        inherit bintools;
+      };
+    };
+
+in
+(if headersOnly then stdenvNoCC else stdenv).mkDerivation (
   finalAttrs:
   {
     pname = "newlib-cygwin${lib.optionalString headersOnly "-headers"}";
diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
index b99f84e67365..8d900d388926 100644
--- a/pkgs/os-specific/cygwin/w32api/default.nix
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -4,11 +4,29 @@
   stdenvNoLibc,
   autoreconfHook,
   windows,
+  newlib-cygwin-headers,
 
   headersOnly ? false,
 }:
 
-(if headersOnly then stdenvNoCC else stdenvNoLibc).mkDerivation (
+let
+  stdenv =
+    let
+      bintools = stdenvNoLibc.cc.bintools.override {
+        libc = newlib-cygwin-headers;
+        noLibc = false;
+      };
+    in
+    stdenvNoLibc.override {
+      cc = stdenvNoLibc.cc.override {
+        libc = newlib-cygwin-headers;
+        noLibc = false;
+        inherit bintools;
+      };
+    };
+
+in
+(if headersOnly then stdenvNoCC else stdenv).mkDerivation (
   {
     pname = "w32api${lib.optionalString headersOnly "-headers"}";
 
