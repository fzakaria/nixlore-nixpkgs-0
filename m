From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3.pkgs.beets: 2.6.1 -> 2.6.2
Date: Sun, 08 Feb 2026 08:56:27 +0000
Message-ID: <488255.patch.c1bfc6dd437e@nixpkgs.nixlore.dev>
In-Reply-To: <488255@nixpkgs.nixlore.dev>
References: <488255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488255/commits/c1bfc6dd437e13b0e54fe8bd04d0cf06dc648214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/beets/compare/v2.6.1...v2.6.2
---
 .../development/python-modules/beets/default.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 6309fbe2d2ea..9399a4d7150e 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -119,28 +119,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.6.1";
+  version = "2.6.2";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TJFno1Hm3swG0qNDjWcVG0YE6zoRTumKqmEyrFGDh7Q=";
+    hash = "sha256-1euYkoM66gnElCbgCgIpj1waq1QvHApUgioJTbSQJ0U=";
   };
   pyproject = true;
   # Waiting for https://github.com/beetbox/beets/pull/6267
   disabled = pythonAtLeast "3.14";
 
-  patches = [
-    # Fixes https://github.com/beetbox/beets/issues/6335
-    (fetchpatch {
-      url = "https://github.com/beetbox/beets/commit/07d3e05a9113668d94a1ab3604ee42e76c641b07.patch";
-      excludes = [
-        "docs/changelog.rst"
-      ];
-      hash = "sha256-+OJLGeByTIuUL0XpneHU5Jzxiq8FSujPPT5Oha0IJEA=";
-    })
-  ]
-  ++ extraPatches;
+  patches = extraPatches;
 
   build-system = [
     poetry-core
