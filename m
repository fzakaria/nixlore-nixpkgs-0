From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamarin-prover: add patch to allow maude 3.5.1
Date: Sun, 07 Dec 2025 22:20:06 +0000
Message-ID: <468808.patch.1dec0296d789@nixpkgs.nixlore.dev>
In-Reply-To: <468808@nixpkgs.nixlore.dev>
References: <468808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468808/commits/1dec0296d78920b574e818d582f0e08c68040fb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes the build failure of tamarin-prover.
The latest version of maude was not allowd in tamarin, which was causing
the build failure.
This patch is in upstream, so it should be removed on the next release.

(cherry picked from commit 1ef3d3a127cc48fd2995d442d9aef31791583f98)
---
 .../science/logic/tamarin-prover/default.nix       | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
index 6d382ed87d3d..889613593601 100644
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ b/pkgs/applications/science/logic/tamarin-prover/default.nix
@@ -9,6 +9,7 @@
   maude,
   graphviz,
   glibcLocales,
+  fetchpatch,
 }:
 
 let
@@ -32,9 +33,6 @@ let
     description = "Security protocol verification in the symbolic model";
     maintainers = [ lib.maintainers.thoughtpolice ];
     hydraPlatforms = lib.platforms.linux; # maude is broken on darwin
-    # Has been broken for a while now:
-    # https://hydra.nixos.org/job/nixpkgs/trunk/tamarin-prover.x86_64-linux
-    broken = true;
   };
 
   # tamarin use symlinks to the LICENSE and Setup.hs files, so for these sublibraries
@@ -150,6 +148,16 @@ mkDerivation (
     isLibrary = false;
     isExecutable = true;
 
+    patches = [
+      # Allows tamarin-prover to run with Maude 3.5.1
+      # This should be removed on the next release
+      (fetchpatch {
+        url = "https://github.com/tamarin-prover/tamarin-prover/commit/1a41b507e7f60d081d8c91cd465386d57f814f11.patch";
+        includes = [ "src/Main/Console.hs" ];
+        hash = "sha256-X8qhscwy+efATrl3rLtn0Xi9M5a2CsFrjBbiqvVRtSE=";
+      })
+    ];
+
     # strip out unneeded deps manually
     doHaddock = false;
     enableSharedExecutables = false;
