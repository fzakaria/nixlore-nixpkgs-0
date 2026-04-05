From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] stdenv/generic: replace // optionalAttrs with nullable attr names
Date: Sun, 05 Apr 2026 00:02:47 +0000
Message-ID: <506793.patch.a42becdd920c@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793/commits/a42becdd920c50b0d0d4169f3510c9c49f6d8998
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert 3 optionalAttrs in the stdenv derivation call to nullable
attribute names: allowedRequisites, contentAddressedByDefault, and
isDarwin sandbox/impureHostDeps.
---
 pkgs/stdenv/generic/default.nix | 121 +++++++++++++++-----------------
 1 file changed, 57 insertions(+), 64 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 8d7f00032bfd..4bc40de7dbd4 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -94,71 +94,64 @@ let
 
     in
     # The stdenv that we are producing.
-    derivation (
-      lib.optionalAttrs (allowedRequisites != null) {
-        allowedRequisites = allowedRequisites ++ defaultNativeBuildInputs ++ defaultBuildInputs;
-      }
-      // lib.optionalAttrs config.contentAddressedByDefault {
-        __contentAddressed = true;
-        outputHashAlgo = "sha256";
-        outputHashMode = "recursive";
-      }
-      // {
-        inherit name pname version;
-        inherit disallowedRequisites;
-
-        # Nix itself uses the `system` field of a derivation to decide where to
-        # build it. This is a bit confusing for cross compilation.
-        inherit (buildPlatform) system;
-
-        builder = shell;
-
-        args = [
-          "-e"
-          ./builder.sh
-        ];
-
-        setup = setupScript;
-
-        # We pretty much never need rpaths on Darwin, since all library path references
-        # are absolute unless we go out of our way to make them relative (like with CF)
-        # TODO: This really wants to be in stdenv/darwin but we don't have hostPlatform
-        # there (yet?) so it goes here until then.
-        preHook =
-          preHook
-          + lib.optionalString buildPlatform.isDarwin ''
-            export NIX_DONT_SET_RPATH_FOR_BUILD=1
-          ''
-          + lib.optionalString (hostPlatform.isDarwin || (!hostPlatform.isElf && !hostPlatform.isMacho)) ''
-            export NIX_DONT_SET_RPATH=1
-            export NIX_NO_SELF_RPATH=1
-          ''
-          + lib.optionalString (hostPlatform.isDarwin && hostPlatform.isMacOS) ''
-            export MACOSX_DEPLOYMENT_TARGET=${hostPlatform.darwinMinVersion}
-          ''
-        # TODO this should be uncommented, but it causes stupid mass rebuilds due to
-        # `pkgsCross.*.buildPackages` not being the same, resulting in cross-compiling
-        # for a target rebuilding all of `nativeBuildInputs` for that target.
-        #
-        # I think the best solution would just be to fixup linux RPATHs so we don't
-        # need to set `-rpath` anywhere.
-        # + lib.optionalString targetPlatform.isDarwin ''
-        #   export NIX_DONT_SET_RPATH_FOR_TARGET=1
-        # ''
-        ;
+    derivation {
+      ${if allowedRequisites != null then "allowedRequisites" else null} =
+        allowedRequisites ++ defaultNativeBuildInputs ++ defaultBuildInputs;
+      ${if config.contentAddressedByDefault then "__contentAddressed" else null} = true;
+      ${if config.contentAddressedByDefault then "outputHashAlgo" else null} = "sha256";
+      ${if config.contentAddressedByDefault then "outputHashMode" else null} = "recursive";
+      inherit name pname version;
+      inherit disallowedRequisites;
+
+      # Nix itself uses the `system` field of a derivation to decide where to
+      # build it. This is a bit confusing for cross compilation.
+      inherit (buildPlatform) system;
+
+      builder = shell;
+
+      args = [
+        "-e"
+        ./builder.sh
+      ];
+
+      setup = setupScript;
+
+      # We pretty much never need rpaths on Darwin, since all library path references
+      # are absolute unless we go out of our way to make them relative (like with CF)
+      # TODO: This really wants to be in stdenv/darwin but we don't have hostPlatform
+      # there (yet?) so it goes here until then.
+      preHook =
+        preHook
+        + lib.optionalString buildPlatform.isDarwin ''
+          export NIX_DONT_SET_RPATH_FOR_BUILD=1
+        ''
+        + lib.optionalString (hostPlatform.isDarwin || (!hostPlatform.isElf && !hostPlatform.isMacho)) ''
+          export NIX_DONT_SET_RPATH=1
+          export NIX_NO_SELF_RPATH=1
+        ''
+        + lib.optionalString (hostPlatform.isDarwin && hostPlatform.isMacOS) ''
+          export MACOSX_DEPLOYMENT_TARGET=${hostPlatform.darwinMinVersion}
+        ''
+      # TODO this should be uncommented, but it causes stupid mass rebuilds due to
+      # `pkgsCross.*.buildPackages` not being the same, resulting in cross-compiling
+      # for a target rebuilding all of `nativeBuildInputs` for that target.
+      #
+      # I think the best solution would just be to fixup linux RPATHs so we don't
+      # need to set `-rpath` anywhere.
+      # + lib.optionalString targetPlatform.isDarwin ''
+      #   export NIX_DONT_SET_RPATH_FOR_TARGET=1
+      # ''
+      ;
 
-        inherit
-          initialPath
-          shell
-          defaultNativeBuildInputs
-          defaultBuildInputs
-          ;
-      }
-      // lib.optionalAttrs buildPlatform.isDarwin {
-        __sandboxProfile = stdenvSandboxProfile;
-        __impureHostDeps = __stdenvImpureHostDeps;
-      }
-    )
+      inherit
+        initialPath
+        shell
+        defaultNativeBuildInputs
+        defaultBuildInputs
+        ;
+      ${if buildPlatform.isDarwin then "__sandboxProfile" else null} = stdenvSandboxProfile;
+      ${if buildPlatform.isDarwin then "__impureHostDeps" else null} = __stdenvImpureHostDeps;
+    }
 
     // {
 
