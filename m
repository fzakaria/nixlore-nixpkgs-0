From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.beets-alternatives: fix test failure on aarch64-linux
Date: Sun, 06 Dec 2026 23:12:47 +0000
Message-ID: <598499.patch.fab7c7b544fd@nixpkgs.nixlore.dev>
In-Reply-To: <598499@nixpkgs.nixlore.dev>
References: <598499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598499/commits/fab7c7b544fd804f2a77a53aaf2a7b7c5a46db7d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beets-alternatives/default.nix    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index b5f74ecbb922..7e5902d444d1 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -31,6 +32,17 @@ buildPythonPackage rec {
     hash = "sha256-PcaEvQRZoJ+iKlnCGoxz2ikJ2QAJKFDVKF29GSgDp/U=";
   };
 
+  patches = [
+    # Fixes test failure described at:
+    # https://github.com/geigerzaehler/beets-alternatives/issues/313
+    # PR:
+    # https://github.com/geigerzaehler/beets-alternatives/pull/315
+    (fetchpatch {
+      url = "https://github.com/geigerzaehler/beets-alternatives/commit/98637bd9355638e7b59b0b507e92200f3026b432.patch";
+      hash = "sha256-s3/0EzqzBDK+8EXTnwzoLaXIJmuY/13Zl3OAQbz1ZhI=";
+    })
+  ];
+
   build-system = [
     hatchling
   ];
