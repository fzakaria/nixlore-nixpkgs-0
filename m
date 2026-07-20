From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.python-lsp-black: remove always true conditions from patches
Date: Mon, 20 Jul 2026 05:50:26 +0000
Message-ID: <543713.patch.29b6b653f819@nixpkgs.nixlore.dev>
In-Reply-To: <543713@nixpkgs.nixlore.dev>
References: <543713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543713/commits/29b6b653f8195f7dc3114bd8c030e34646ceb67c
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-lsp-black/default.nix              | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index d68d9b3053eb..2f8356d7eeb1 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   black,
   fetchpatch,
@@ -30,26 +29,23 @@ buildPythonPackage rec {
     hash = "sha256-nV6mePSWzfPW2RwXg/mxgzfT9wD95mmTuPnPEro1kEY=";
   };
 
-  patches =
-    /**
-      includes a series of patches fixing tests not yet released as 2.0.1+ version
-       they are meant to keep up to date with black releases
-    */
-    lib.optional (lib.versionAtLeast black.version "24.2.0") (fetchpatch {
+  patches = [
+    # includes a series of patches fixing tests not yet released as 2.0.1+ version
+    # they are meant to keep up to date with black releases
+    (fetchpatch {
       url = "https://github.com/python-lsp/python-lsp-black/commit/d43b41431379f9c9bb05fab158c4d97e6d515f8f.patch";
       hash = "sha256-38bYU27+xtA8Kq3appXTkNnkG5/XgrUJ2nQ5+yuSU2U=";
     })
-    ++ lib.optional (lib.versionAtLeast black.version "24.3.0") (fetchpatch {
+    (fetchpatch {
       url = "https://github.com/python-lsp/python-lsp-black/commit/9298585a9d14d25920c33b188d79e820dc98d4a9.patch";
       hash = "sha256-4u0VIS7eidVEiKRW2wc8lJVkJwhzJD/M+uuqmTtiZ7E=";
     })
     # https://github.com/python-lsp/python-lsp-black/pull/65 (black >= 26.5)
-    ++ [
-      (fetchpatch {
-        url = "https://github.com/python-lsp/python-lsp-black/commit/35b5bc6f944bddac0c896127dc44a9404e95f482.patch";
-        hash = "sha256-FRxM8leFVkPjRiR3wNjy5g5BazHc6ZvtnoI8Qgz4co4=";
-      })
-    ];
+    (fetchpatch {
+      url = "https://github.com/python-lsp/python-lsp-black/commit/35b5bc6f944bddac0c896127dc44a9404e95f482.patch";
+      hash = "sha256-FRxM8leFVkPjRiR3wNjy5g5BazHc6ZvtnoI8Qgz4co4=";
+    })
+  ];
 
   build-system = [ setuptools ];
 
