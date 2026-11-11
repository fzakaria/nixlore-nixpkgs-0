From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unified-memory-framework: 1.2.0 -> 1.3.0
Date: Wed, 11 Nov 2026 01:41:45 +0000
Message-ID: <586515.patch.31b3b3851383@nixpkgs.nixlore.dev>
In-Reply-To: <586515@nixpkgs.nixlore.dev>
References: <586515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586515/commits/31b3b38513835c9e077b00c9bfc79a2af4ac5cd9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/unified-memory-framework/package.nix   | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index c34898aa433c..f62a04f56286 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   cmake,
   ninja,
@@ -25,7 +24,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unified-memory-framework";
-  version = "1.2.0";
+  version = "1.3.0";
 
   nativeBuildInputs = [
     cmake
@@ -61,31 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "oneapi-src";
     repo = "unified-memory-framework";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HC4ZtW9rcoY9krWJnhdD/vwborBVKjbaZKyS/5MmRjw=";
+    hash = "sha256-yMFKUUS05obXTI0T3G1QYtT+hbjdjY18BuYueOtRjco=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    # The IPC test scripts put `#!/bin/bash` after the license header, so
-    # ctest cannot execute them (exec format error).
-    # https://github.com/oneapi-src/unified-memory-framework/pull/1618
-    (fetchpatch {
-      name = "move-shebangs-to-the-top.patch";
-      url = "https://github.com/oneapi-src/unified-memory-framework/commit/3ab0bc195f72060555f154475ec3abe01d2ba742.patch";
-      hash = "sha256-0+dgOFNmGrxXPWxtsc1mvzj0V8+eJhH2HkGooDcNdhs=";
-    })
-    # Several file provider tests share a backing file name in the same
-    # working directory and race when ctest runs them in parallel.
-    # https://github.com/oneapi-src/unified-memory-framework/pull/1620
-    (fetchpatch {
-      name = "use-different-temporary-file-names.patch";
-      url = "https://github.com/oneapi-src/unified-memory-framework/commit/afa229239daabfee2722f780f83d933654d5965a.patch";
-      hash = "sha256-mDQCz9sAxFemsGGhY6hwx4vsQgSrchuik/a4+7Gdp9M=";
-    })
-  ];
-
   postPatch = ''
     # The CMake tries to find out the version via git.
     # Since we're not in a clone, git describe won't work.
