From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brotli: fix out-of-bound write
Date: Wed, 21 Oct 2026 12:59:56 +0000
Message-ID: <576823.patch.7ae5cb7c496c@nixpkgs.nixlore.dev>
In-Reply-To: <576823@nixpkgs.nixlore.dev>
References: <576823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576823/commits/7ae5cb7c496cefc7e03c2b1719888c8cdada868f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 187cc6729b1f193c3f6b9e03ce6b0893b5832320)
---
 pkgs/by-name/br/brotli/package.nix     |  6 ++++++
 pkgs/development/web/nodejs/nodejs.nix | 16 +---------------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/br/brotli/package.nix b/pkgs/by-name/br/brotli/package.nix
index c6cc9bc0e8bb..959e91fd2943 100644
--- a/pkgs/by-name/br/brotli/package.nix
+++ b/pkgs/by-name/br/brotli/package.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/google/brotli/commit/e230f474b87134e8c6c85b630084c612057f253e.patch";
       hash = "sha256-QERl8RHJz7tFr++hZIYwdj1/ogPpjArC+ia8S/bWxKk=";
     })
+
+    # Fix for CVE-2026-111497
+    (fetchurl {
+      url = "https://github.com/google/brotli/commit/0ed4268a4401abcb4472096340477cf4af7d1a2b.patch?full_index=1";
+      hash = "sha256-1vliUJAAIj3vcGKVgim9CEV+XgMuftDR2U+3kLBUsfw=";
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index bf0946f417f2..0412e0555ec7 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -150,22 +150,8 @@ let
   useSharedZstd = lib.versionAtLeast version "22.15";
 
   sharedLibDeps = {
-    # TODO: remove this on staging and land with https://github.com/NixOS/nixpkgs/pull/576792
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
-
     inherit
+      brotli
       libuv
       nghttp2
       nghttp3
