From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 20:57:49 +0000
Message-ID: <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
In-Reply-To: <532468@nixpkgs.nixlore.dev>
References: <532468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468/commits/d0d0d13b648cfcc7a021bf6a11d76a8c29a67571
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quake3arena's pak0.pk3 cannot be fetched automatically; it must be added
to the store by hand. Until then the package fails to build, which trips
up automated evaluation (Hydra, nixpkgs-review).

Add a conditional meta.problems.broken entry that is present only while the
required store path is missing. This marks the package unavailable so
automated evaluation skips it, while showing the user the actionable
instructions for obtaining pak0.pk3 instead of a generic broken error.
The wrapper merges its content packs' problems, so building the runnable
quake3arena surfaces the same message. Providing the file makes the store
path exist and clears the problem.

The store-path probe is wrapped in builtins.tryEval: reading the unfree
src's outPath throws under restrictive configs (e.g. Hydra's tarball job),
which would otherwise abort meta evaluation. String context is discarded so
the probe never realises the file.

The demo variants use ordinary fetchurl content and are unaffected.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/games/quake3/content/arena.nix   | 70 +++++++++++++++++----------
 pkgs/games/quake3/wrapper/default.nix |  3 ++
 2 files changed, 48 insertions(+), 25 deletions(-)

diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
index cb215cd263af..e0045b6b8608 100644
--- a/pkgs/games/quake3/content/arena.nix
+++ b/pkgs/games/quake3/content/arena.nix
@@ -1,39 +1,20 @@
 {
   lib,
   stdenv,
-  fetchzip,
   requireFile,
 }:
 
-let
-  version = "1.32c";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "quake3arenadata";
-  inherit version;
+  version = "1.32c";
 
-  src = requireFile rec {
+  src = requireFile {
     name = "pak0.pk3";
     hash = "sha256-fOizkQYgzVCgnk8RAPQm6MYYD2iJXVifgOa9la9UvK4=";
-    message = ''
-      Quake 3 Arena requires the original ${name} file, from any legal source of the game.
-
-      This could be an old CD-ROM you have lying around or you can try to buy the game.
-
-      To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
-
-      Please note, there are plenty of versions of this file online like:
-
-      - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
-      - https://archive.org/details/quake-3-arena
-
-      However, none of these have the blessing of ID-Software and thus do not qualify.
-
-      Once you download a version or checked your old CD-ROM, locate the ${name} file
-      inside the baseq3 folder and then run the following command on it:
-
-      nix-prefetch-url file:///path/to/baseq3/${name}
-    '';
+    # The actionable guidance lives in meta.problems.broken below; this only
+    # satisfies requireFile's API and is not reached in practice, since the
+    # broken problem refuses evaluation before this builder would run.
+    message = "pak0.pk3 has not been added to the Nix store.";
   };
 
   buildCommand = ''
@@ -60,6 +41,45 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.idsoftware.com/";
     license = lib.licenses.unfreeRedistributable;
     platforms = lib.platforms.all;
+    # pak0.pk3 cannot be fetched automatically; it must be added to the store by
+    # hand. Until the store path exists the package cannot be built, so flag it
+    # as a broken problem. This both keeps automated evaluation (Hydra,
+    # nixpkgs-review, ...) from tripping over the build failure and shows the
+    # user a friendly, actionable message instead of a generic "broken" error.
+    # Providing the file makes the store path exist and clears the problem.
+    #
+    # tryEval guards against restrictive configs: reading the unfree src's store
+    # path throws an "unfree license" error under e.g. Hydra's tarball job,
+    # which would otherwise abort meta evaluation. Context is discarded so the
+    # probe never realises the file; the only catchable error is that guard, in
+    # which case we simply treat the data as unavailable.
+    problems =
+      let
+        probe = builtins.tryEval (
+          builtins.pathExists (builtins.unsafeDiscardStringContext finalAttrs.src.outPath)
+        );
+      in
+      lib.optionalAttrs (!(probe.success && probe.value)) {
+        broken.message = ''
+          Quake 3 Arena requires the original ${finalAttrs.src.name} file, from any legal source of the game.
+
+          This could be an old CD-ROM you have lying around or you can try to buy the game.
+
+          To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
+
+          Please note, there are plenty of versions of this file online like:
+
+          - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
+          - https://archive.org/details/quake-3-arena
+
+          However, none of these have the blessing of ID-Software and thus do not qualify.
+
+          Once you download a version or checked your old CD-ROM, locate the ${finalAttrs.src.name} file
+          inside the baseq3 folder and then run the following command on it:
+
+          nix-prefetch-url file:///path/to/baseq3/${finalAttrs.src.name}
+        '';
+      };
     maintainers = [ ];
   };
 })
diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index 0a69a3ce39dc..740d4c0725ba 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -73,5 +73,8 @@ stdenv.mkDerivation {
       license
       ;
     inherit (ioquake3.meta) platforms;
+    # Surface any content pack's problems (e.g. quake3arena's missing pak0.pk3)
+    # on the wrapper too, so building it shows the same actionable message.
+    problems = lib.mergeAttrsList (map (pak: pak.meta.problems or { }) paks);
   };
 }
