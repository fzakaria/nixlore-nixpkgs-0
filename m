From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: fix generator scripts failing to import the nanopb module
Date: Tue, 08 Dec 2026 02:12:42 +0000
Message-ID: <599050.patch.30d0e2dab886@nixpkgs.nixlore.dev>
In-Reply-To: <599050@nixpkgs.nixlore.dev>
References: <599050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599050/commits/30d0e2dab886c6b1ce5b1f0d62c7a4b614e64192
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapPythonPrograms reads `pythonPath`, not `propagatedBuildInputs`, so the
wrapped scripts never had the nanopb python module on their path, and
nanopb_generator.py was copied after wrapping so it was not wrapped at all.

Wrap all three scripts with nanopb-proto in pythonPath and protoc on PATH,
and make the shims import the installed module instead of the sibling
nanopb_generator.py, which is now a bash wrapper.

Fixes #511619

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
(cherry picked from commit b78e31ba990244d90fda955bc5d16675630df056)
---
 pkgs/by-name/na/nanopb/generator.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
index a79fd6fc2654..dfc8769e6b59 100644
--- a/pkgs/by-name/na/nanopb/generator.nix
+++ b/pkgs/by-name/na/nanopb/generator.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   python3,
   stdenvNoCC,
   protobuf,
@@ -18,11 +19,26 @@ stdenvNoCC.mkDerivation {
     python3.pkgs.nanopb-proto
   ];
 
+  pythonPath = [ python3.pkgs.nanopb-proto ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ protobuf ])
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
-    cp ${generator-out}/bin/protoc-gen-nanopb $out/bin/
-    cp ${generator-out}/bin/nanopb_generator $out/bin/
+    cp ${generator-out}/bin/{protoc-gen-nanopb,nanopb_generator,nanopb_generator.py} $out/bin/
+    chmod +w $out/bin/*
+
+    # These shims import the sibling nanopb_generator.py, which becomes a bash
+    # wrapper once wrapped; import the installed python module instead.
+    substituteInPlace $out/bin/protoc-gen-nanopb $out/bin/nanopb_generator \
+      --replace-fail "from nanopb_generator import *" \
+                     "from nanopb.generator.nanopb_generator import *"
+
     wrapPythonPrograms
-    cp ${generator-out}/bin/nanopb_generator.py $out/bin/
   '';
 }
