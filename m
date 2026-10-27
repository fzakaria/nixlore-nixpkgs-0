From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rdkit: fix hash for `yaehmop`
Date: Tue, 27 Oct 2026 06:23:39 +0000
Message-ID: <579551.patch.edfb9fbdd57d@nixpkgs.nixlore.dev>
In-Reply-To: <579551@nixpkgs.nixlore.dev>
References: <579551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579551/commits/edfb9fbdd57ddb6b417302df70d3a82d49c83883
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its `rev` was changed in https://github.com/NixOS/nixpkgs/pull/446340
but without updating its `hash`, so anyone with a cached copy of this
package was actually running the old v2024.03.1.

after fixing the hash, we can drop the patching logic because it's been
upstreamed. in fact, the _only_ difference between v2024.03.1 and
v2025.03.1 is that it now contains the patch we were previously applying.

https://github.com/greglandrum/yaehmop/compare/v2024.03.1...v2025.03.1

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../python-modules/rdkit/default.nix          | 21 +++++--------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 6e5e7efcc2bc..414b63f258f8 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchzip,
-  applyPatches,
   replaceVars,
   cmake,
   comic-neue,
@@ -33,21 +32,11 @@ let
       tag = "v1.0.10";
       hash = "sha256-ee2Oxvo2d7Yb59lN0zkrbFqy/3rOvVLo6qdS+f23wVQ=";
     };
-    yaehmop = applyPatches {
-      src = fetchFromGitHub {
-        owner = "greglandrum";
-        repo = "yaehmop";
-        rev = "v2025.03.1";
-        hash = "sha256-rhR7Ev+9Fk/Ks7R2x2SjWu1L/48a4zHDHUBohx1Dw/M=";
-      };
-
-      # Compatibility with CMake < 3.5 has been removed from CMake.
-      postPatch = ''
-        substituteInPlace tightbind/CMakeLists.txt \
-          --replace-fail \
-            "cmake_minimum_required(VERSION 3.0)" \
-            "cmake_minimum_required(VERSION 3.5)"
-      '';
+    yaehmop = fetchFromGitHub {
+      owner = "greglandrum";
+      repo = "yaehmop";
+      tag = "v2025.03.1";
+      hash = "sha256-wJrF/7uWPdX3IKumP06ZPDlEICETj7UEqHE+5d4t01k=";
     };
     freesasa = fetchFromGitHub {
       owner = "mittinatten";
