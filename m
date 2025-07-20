From: =?utf-8?q?Viktor_Poceduli=C4=87?= <kvik@a-b.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] improve source extraction
Date: Sun, 20 Jul 2025 15:26:04 +0000
Message-ID: <426961.patch.731f2eac81f1@nixpkgs.nixlore.dev>
In-Reply-To: <426961@nixpkgs.nixlore.dev>
References: <426961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426961/commits/731f2eac81f1c19a4c6f378a35f62029f09b6947
X-GitHub-Login: okvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylucidio/default.nix      | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pylucidio/default.nix b/pkgs/development/python-modules/pylucidio/default.nix
index 8a0d0e8d02eb..3f0c31fed0f2 100644
--- a/pkgs/development/python-modules/pylucidio/default.nix
+++ b/pkgs/development/python-modules/pylucidio/default.nix
@@ -6,26 +6,26 @@
   pyserial,
 }:
 
+let
+  version = "2.4.0";
+  majorMinor = lib.versions.majorMinor version;
+in
 buildPythonPackage rec {
   pname = "pylucidio";
-  version = "2.4";
+  inherit version;
   pyproject = true;
 
   src = fetchzip {
-    url = "https://www.lucid-control.com/wp-content/uploads/Software/LucidControlAPI/PyLucidIo/${version}/pyLucidIo-${version}.zip";
-    hash = "sha256-uIG5f26oXPSpWkqZSq5Voq7hZwUkQ1oQQutpxDYW834=";
+    url = "https://www.lucid-control.com/wp-content/uploads/Software/LucidControlAPI/PyLucidIo/${majorMinor}/pyLucidIo-${majorMinor}.zip";
+    hash = "sha256-//TkFhHQorTRCF1ucLGf0/1B/6thmXWhnB7pwXpw1QE=";
     stripRoot = false;
+    postFetch = ''
+      cd $out
+      tar -xf pylucidio-${version}.tar.gz --strip-components=1
+      rm pylucidio-${version}.tar.gz *.whl
+    '';
   };
 
-  unpackPhase = ''
-    runHook preUnpack
-
-    tar xf $src/pylucidio-${version}*.tar.gz
-    sourceRoot=$(echo pylucidio-${version}*)
-
-    runHook postUnpack
-  '';
-
   build-system = [ pdm-backend ];
 
   dependencies = [ pyserial ];
