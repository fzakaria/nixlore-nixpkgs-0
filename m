From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] makeModulesClosure: Add `allowEmpty` to harden against modules vanishing
Date: Sat, 23 Aug 2025 22:41:56 +0000
Message-ID: <436304.patch.f871fd6f2cb4@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304/commits/f871fd6f2cb40d07a7b5c9a4d6c4251064244dce
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in https://github.com/NixOS/nixpkgs/pull/423933 caused
previously working calls to `pkgs.makeModulesClosure` to produce empty
outputs, when paired with `allowMissing = true;`.

In turn, this broke boot in those systems, as instead of having kernel
modules (as one would expect), instead there was nothing to load.

This is not only a weird edge case, as due to how the options compose in
the NixOS modules system, `allowMissing` is de-facto required in some
use-cases. (See e.g. https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1008362877 )

The choice of `allowEmpty` being set to `false` by default matches the
default assumptions from `allowMissing`: something should be produced.

This *may* break some builds, but it will break them at build time,
rather than breaking boot. In this situation setting `allowEmpty` will
be the solution to fix this issue.

This is a tradeoff: break the usage of `makeModulesClosure` at build
time for those that wanted an empty output, or break the usage of
`makeModulesClosure` at boot for the others.

The latter is much much much preferrable, since it prevents problematic
situations where a remote system is stuck not booting, without remote
hands. The former situation will only be groan-inducing.

This change was tested with Mobile NixOS. Between #423933 and this
change, it *will* produce broken stage-1 systems for modular kernels.
With this change, it breaks the builds. ***This is as expected.***

This could be worked around within NixOS outright, by having the
`makeModulesClosure` function check for `modules` output, but that might
be a worse workaround, and may cause weirder breakage. It especially
will make it much weirder to wrap one's head around `makeModulesClosure`.

Signed-off-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 pkgs/build-support/kernel/modules-closure.nix | 3 +++
 pkgs/build-support/kernel/modules-closure.sh  | 2 +-
 pkgs/top-level/all-packages.nix               | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index 4b7b3866d684..f1bd2d8bf032 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -21,6 +21,8 @@
   rootModules,
   # When `true`, missing modules won't fail the build.
   allowMissing ? false,
+  # When `true`, an empty output won't fail the build.
+  allowEmpty ? false,
   # A list of firmware paths to be included in the closure.
   extraFirmwarePaths ? [ ],
 }:
@@ -37,6 +39,7 @@ stdenvNoCC.mkDerivation {
     firmware
     rootModules
     allowMissing
+    allowEmpty
     extraFirmwarePaths
     ;
   allowedReferences = [ "out" ];
diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 45423d21a570..f99f0e1b79b7 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -2,7 +2,7 @@
 # exist. Because the rest of the script assumes it does exist, we
 # handle this special case first.
 if ! test -d "$kernel/lib/modules"; then
-    if test -z "$rootModules" || test -n "$allowMissing"; then
+    if (test -z "$rootModules" || test -n "$allowMissing") && test -n "$allowEmpty"; then
         mkdir -p "$out"
         exit 0
     else
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 723cabd009a6..ed05f683efb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -766,6 +766,7 @@ with pkgs;
       firmware,
       rootModules,
       allowMissing ? false,
+      allowEmpty ? false,
       extraFirmwarePaths ? [ ],
     }:
     callPackage ../build-support/kernel/modules-closure.nix {
@@ -774,6 +775,7 @@ with pkgs;
         firmware
         rootModules
         allowMissing
+        allowEmpty
         extraFirmwarePaths
         ;
     };
