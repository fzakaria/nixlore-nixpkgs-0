From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_Revert_"haskell.compiler.ghc981:_build_stage_2_comp?= =?utf-8?q?iler_for_=E2=80=9Cnative_cross=E2=80=9D"?=
Date: Mon, 04 Aug 2025 16:50:23 +0000
Message-ID: <430983.patch.e41ac2f2a670@nixpkgs.nixlore.dev>
In-Reply-To: <430983@nixpkgs.nixlore.dev>
References: <430983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430983/commits/e41ac2f2a67046824a36af1d9456b277d061ab38
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1dc7345389a2baced186589cab9824cec3dc0281.

Reason for revert: The change doesn't work as in intended, i.e. hadrian
refuses to build a Stage2 compiler as requested in the “native cross”
case. Thus the canExecute condition only served to confuse
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 7d652f4f8111..05bfe260e7c0 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -132,10 +132,12 @@
     -- no way to set this via the command line
     finalStage :: Stage
     finalStage = ${
-      # Always build the stage 2 compiler if possible.
-      # TODO(@sternensemann): unify condition with make-built GHCs
-      if stdenv.hostPlatform.canExecute stdenv.targetPlatform then
-        "Stage2" # native compiler or “native” cross e.g. pkgsStatic
+      # N. B. hadrian ignores this setting if it doesn't agree it's possible,
+      # i.e. when its cross-compiling setting is true. So while we could, in theory,
+      # build Stage2 if hostPlatform.canExecute targetPlatform, hadrian won't play
+      # ball (with make, Stage2 was built if hostPlatform.system == targetPlatform.system).
+      if stdenv.hostPlatform == stdenv.targetPlatform then
+        "Stage2" # native compiler
       else
         "Stage1" # cross compiler
     }
