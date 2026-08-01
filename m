From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl_2_4_6: skip `elf-sans-immobile.test.sh` to avoid ZFS hang
Date: Sat, 01 Aug 2026 09:00:44 +0000
Message-ID: <548013.patch.737e9afb7091@nixpkgs.nixlore.dev>
In-Reply-To: <548013@nixpkgs.nixlore.dev>
References: <548013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548013/commits/737e9afb7091fcb05d9addf9c89aa331249bba97
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for https://github.com/NixOS/nixpkgs/issues/544703.
The real issue is with ZFS, and will hopefully be fixed soon
(https://github.com/openzfs/zfs/issues/18135).
---
 pkgs/development/compilers/sbcl/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 3289dd72f3ab..7af5780c6d93 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -186,6 +186,19 @@ stdenv.mkDerivation (finalAttrs: {
         ./patches/dynamic-space-size-envvar-2.5.2-tests.patch
       ];
 
+  postPatch =
+    # On SBCL < 2.5.0, `elf-sans-immobile.test.sh` triggers a bug in ZFS and
+    # causes the build to hang indefinitely. See:
+    # https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5141409041
+    # https://github.com/openzfs/zfs/issues/18135#issuecomment-5141375047
+    # To unbreak Hydra, skip the test.
+    if lib.versionOlder finalAttrs.version "2.5.0" then
+      ''
+        rm tests/elf-sans-immobile.test.sh
+      ''
+    else
+      null;
+
   sbclPatchPhase =
     lib.optionalString (finalAttrs.disabledTestFiles != [ ]) ''
       (cd tests ; rm -f ${lib.concatStringsSep " " finalAttrs.disabledTestFiles})
