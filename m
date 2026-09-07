From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools: use lib-style public attrset
Date: Mon, 07 Sep 2026 20:47:13 +0000
Message-ID: <561025.patch.8bc7183610ad@nixpkgs.nixlore.dev>
In-Reply-To: <561025@nixpkgs.nixlore.dev>
References: <561025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561025/commits/8bc7183610ad26248f4fbd0f1fd65bc243ac86cc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some sub-libraries of lib do this too. With a pattern like this, you
can define helpers that sit between the public functions - less scrolling
needed, and we'll have fewer diffs that just move stuff from internal to
public or vice versa.

It also makes dockerTools a first class value in dockerTools, which is
useful in the next commit...
---
 pkgs/build-support/docker/default.nix | 41 +++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8efa2aedc601..e3d0902a3335 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -114,8 +114,6 @@ let
     compressors.${compressor}
       or (throw "in docker image ${imageName}: compressor must be one of: [${toString (builtins.attrNames compressors)}]");
 
-in
-rec {
   examples = callPackage ./examples.nix {
     inherit
       buildImage
@@ -1449,4 +1447,41 @@ rec {
       passthru = { inherit (stream) imageTag; };
       nativeBuildInputs = compress.nativeInputs;
     } "${stream} | ${compress.compress} > $out";
-}
+
+  /**
+    The returned dockerTools attrset.
+    Can be used for self-references, e.g. makes `.examples` after `.override`
+    coherent.
+  */
+  dockerTools = {
+    inherit
+      binSh
+      buildImage
+      buildImageWithNixDb
+      buildLayeredImage
+      buildLayeredImageWithNixDb
+      buildNixShellImage
+      caCertificates
+      examples
+      exportImage
+      fakeNss
+      mergeDrvs
+      mergeImages
+      # `mkPureLayer` was grandfathered in. Might be ok to deprecate as public interface?
+      mkPureLayer
+      # `mkRootLayer` was grandfathered in. Might be ok to deprecate as public interface?
+      mkRootLayer
+      pullImage
+      # `runWithOverlay` was grandfathered in. Might be ok to deprecate as public interface?
+      runWithOverlay
+      shadowSetup
+      shellScript
+      streamLayeredImage
+      streamNixShellImage
+      tarsum
+      tests
+      usrBinEnv
+      ;
+  };
+in
+dockerTools
