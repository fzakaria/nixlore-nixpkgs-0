From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] beamPackages.mixRelease: use writableTmpDirAsHomeHook
Date: Tue, 15 Sep 2026 04:39:01 +0000
Message-ID: <563431.patch.71cfdbc3598c@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431/commits/71cfdbc3598cd14e94a5b36297326b2281522ed7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index d8fb15bd89c2..d585a4c5ca30 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -12,6 +12,7 @@
   ripgrep,
   bbe,
   makeWrapper,
+  writableTmpDirAsHomeHook,
   coreutils,
   gnused,
   gnugrep,
@@ -116,6 +117,7 @@ lib.extendMkDerivation {
             git
             makeWrapper
             ripgrep
+            writableTmpDirAsHomeHook
 
             mixBuildDirHook
             mixCompileHook
@@ -162,14 +164,6 @@ lib.extendMkDerivation {
       // (attrs.env or { });
 
       postUnpack = ''
-        # Mix and Hex
-        export MIX_HOME="$TEMPDIR/mix"
-        export HEX_HOME="$TEMPDIR/hex"
-
-        # Rebar
-        export REBAR_GLOBAL_CONFIG_DIR="$TEMPDIR/rebar3"
-        export REBAR_CACHE_DIR="$TEMPDIR/rebar3.cache"
-
         ${lib.optionalString (mixFodDeps != null) ''
           # Compilation of the dependencies will require that the dependency path is
           # writable, thus a copy to the $TEMPDIR is inevitable here.
