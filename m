From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: enable structuredAttrs
Date: Sat, 13 Dec 2025 10:09:43 +0000
Message-ID: <470402.patch.5a5e4fe70bd8@nixpkgs.nixlore.dev>
In-Reply-To: <470402@nixpkgs.nixlore.dev>
References: <470402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470402/commits/5a5e4fe70bd850531d961a2a25af438b67b0ac30
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 5996239a16b4..e3af855f3e61 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -88,30 +88,37 @@ lib.makeOverridable (
       lib.flatten
       (lib.remove null)
     ];
+
+    pkgs = builtins.toJSON chosenOutputs;
   in
   runCommand name
     (
-      rec {
+      {
+        env = {
+          inherit
+            pkgs
+            extraPrefix
+            ignoreCollisions
+            checkCollisionContents
+            ignoreSingleFileOutputs
+            manifest
+            ;
+          pathsToLinkJSON = builtins.toJSON pathsToLink;
+          extraPathsFrom = toString (lib.optional includeClosures (writeClosure pathsForClosure));
+        };
         inherit
-          manifest
-          ignoreCollisions
-          checkCollisionContents
-          ignoreSingleFileOutputs
           passthru
           meta
           pathsToLink
-          extraPrefix
           postBuild
           nativeBuildInputs
           buildInputs
           ;
-        pathsToLinkJSON = builtins.toJSON pathsToLink;
-        pkgs = builtins.toJSON chosenOutputs;
-        extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
         preferLocalBuild = true;
         allowSubstitutes = false;
         # XXX: The size is somewhat arbitrary
         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
+        __structuredAttrs = true;
       }
       // lib.optionalAttrs (pname != null) {
         inherit pname;
