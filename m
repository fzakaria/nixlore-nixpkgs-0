From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.VST: build the `vst` target
Date: Wed, 30 Sep 2026 14:43:36 +0000
Message-ID: <568683.patch.33ca2257d237@nixpkgs.nixlore.dev>
In-Reply-To: <568683@nixpkgs.nixlore.dev>
References: <568683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568683/commits/33ca2257d237797babc3940d6a77d99b2ad3d7f1
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vst` is the library proper; the default target is `vst $(PROGSDIR)`,
which also builds the test suite (progs64, since BITSIZE=64).  The opam
package builds `vst` too.

`make test` is `make vst progs64`, so running it as the check phase keeps
the test suite building exactly as before.  The check phase runs before
the install phase, which installs progs64 as well.

The `vst` and `test` targets appeared in VST 2.10, so keep the previous
behaviour for the older releases.

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/rocq-modules/VST/default.nix | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/VST/default.nix b/pkgs/development/rocq-modules/VST/default.nix
index f8e0067d591c..e5244ddb3232 100644
--- a/pkgs/development/rocq-modules/VST/default.nix
+++ b/pkgs/development/rocq-modules/VST/default.nix
@@ -23,7 +23,7 @@ let
   ];
 in
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "coq${coq.coq-version}-VST";
   namePrefix = [ ];
   displayVersion = {
@@ -79,6 +79,15 @@ mkCoqDerivation {
     "IGNORECOMPCERTVERSION=true"
   ];
 
+  # The default target is `vst progs64`, where progs64 is the test suite;
+  # `vst` alone is the library, as built by the opam package.
+  buildFlags = [ "vst" ];
+
+  # `make test` is `make vst progs64`, so this only builds the test suite.
+  # It runs before the install phase, which installs progs64 as well.
+  doCheck = true;
+  checkTarget = "test";
+
   postInstall = ''
     for d in msl veric floyd sepcomp progs64
     do
@@ -91,4 +100,12 @@ mkCoqDerivation {
     homepage = "https://vst.cs.princeton.edu/";
     inherit (compcert.meta) platforms;
   };
-}
+}).overrideAttrs
+  (
+    o:
+    # The `vst` and `test` targets appeared in VST 2.10.
+    lib.optionalAttrs (o.version != "dev" && lib.versionOlder o.version "2.10") {
+      buildFlags = [ ];
+      doCheck = false;
+    }
+  )
