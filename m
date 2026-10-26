From: =?utf-8?q?Estev=C3=A3o?= <estevao.biondi@mzgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodejs_22,nodejs_24,nodejs_26: fix shared library vulnerabilities
Date: Mon, 26 Oct 2026 13:53:23 +0000
Message-ID: <579225.patch.8cb59db61700@nixpkgs.nixlore.dev>
In-Reply-To: <579225@nixpkgs.nixlore.dev>
References: <579225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579225/commits/8cb59db61700638072209c97091958c71cf68c36
X-GitHub-Login: tevass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use shared c-ares 1.34.9 instead of 1.34.8 for all three Node.js lines,
matching their October security releases. Keep the override scoped to
Node.js while the global c-ares update propagates from staging.

Apply the existing shared Brotli fix to Node.js 24 as well, so linking
against Nixpkgs Brotli does not retain CVE-2026-111497 after updating the
Node.js source release.

https://github.com/c-ares/c-ares/releases/tag/v1.34.9
https://github.com/NixOS/nixpkgs/pull/576217
https://github.com/NixOS/nixpkgs/pull/576792
https://nodejs.org/en/blog/vulnerability/october-2026-security-releases

Assisted-by: Codex (GPT-6)
---
 pkgs/development/web/nodejs/nodejs.nix | 38 ++++++++++++++++----------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8a6b5d9ebe1f..d9c59f913d1e 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -135,19 +135,15 @@ let
 
   sharedLibDeps = {
     # TODO: remove this on staging and land with https://github.com/NixOS/nixpkgs/pull/576792
-    brotli =
-      if majorVersion == "24" then
-        brotli
-      else
-        brotli.overrideAttrs (old: {
-          patches = old.patches ++ [
-            # Fix for CVE-2026-111497
-            (fetchurl {
-              url = "https://github.com/google/brotli/commit/0ed4268a4401abcb4472096340477cf4af7d1a2b.patch?full_index=1";
-              hash = "sha256-1vliUJAAIj3vcGKVgim9CEV+XgMuftDR2U+3kLBUsfw=";
-            })
-          ];
-        });
+    brotli = brotli.overrideAttrs (old: {
+      patches = old.patches ++ [
+        # Fix for CVE-2026-111497
+        (fetchurl {
+          url = "https://github.com/google/brotli/commit/0ed4268a4401abcb4472096340477cf4af7d1a2b.patch?full_index=1";
+          hash = "sha256-1vliUJAAIj3vcGKVgim9CEV+XgMuftDR2U+3kLBUsfw=";
+        })
+      ];
+    });
 
     inherit
       libuv
@@ -158,7 +154,21 @@ let
       uvwasi
       zlib
       ;
-    cares = c-ares;
+    # TODO: remove when https://github.com/NixOS/nixpkgs/pull/576217 reaches master.
+    cares = c-ares.overrideAttrs (
+      finalAttrs: oldAttrs: {
+        version = "1.34.9";
+        src = fetchurl {
+          url = "https://github.com/c-ares/c-ares/releases/download/v${finalAttrs.version}/c-ares-${finalAttrs.version}.tar.gz";
+          hash = "sha256-k2S3ChLrWaBoMPtIjZNX+QEA3/DZiyPqNZOhg9Q+by8=";
+        };
+        meta = oldAttrs.meta // {
+          changelog = "https://c-ares.org/changelog.html#${
+            lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+          }";
+        };
+      }
+    );
     http-parser = llhttp;
   }
   // (lib.optionalAttrs useSharedAbseilAndHighway {
