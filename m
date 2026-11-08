From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-js: 3.21.4 -> 4.0.3
Date: Sun, 08 Nov 2026 14:06:20 +0000
Message-ID: <584956.patch.750324b541b9@nixpkgs.nixlore.dev>
In-Reply-To: <584956@nixpkgs.nixlore.dev>
References: <584956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584956/commits/750324b541b97fca0f66f3294591c9e853b109a1
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also
  * Use bzlmod; for that, materialize the BCR in a derivation to
    avoid downloading it at build time.
  * Switch to bazel_9
  * Adopting this package that didn't have a maintainer.
---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 27 ++++++++++++++---------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index b61a7a74cc8e..c96cdf509872 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -3,7 +3,7 @@
   gcc14Stdenv,
   lib,
   buildBazelPackage,
-  bazel_7,
+  bazel_9,
   fetchFromGitHub,
   cctools,
 }:
@@ -17,19 +17,30 @@ let
       }
     else
       buildBazelPackage;
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "0aeaaaeee4bb913e21853a0ee0b935b2c114ae3f";
+    hash = "sha256-OZjzzwO2+SmlhJvkTaW26gNvmZx0amCLF6e6MGJkRlI=";
+  };
 in
 buildBazelPackage' rec {
   pname = "protoc-gen-js";
-  version = "3.21.4";
+  version = "4.0.3";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf-javascript";
     rev = "v${version}";
-    hash = "sha256-eIOtVRnHv2oz4xuVc4aL6JmhpvlODQjXHt1eJHsjnLg=";
+    hash = "sha256-fcLtBXXAnK1iunrDfT9V8aX6AbaWgCeS0lcueuThM5s=";
   };
 
-  bazel = bazel_7;
+  bazelFlags = [
+    "--registry"
+    "file://${registry}"
+  ];
+
+  bazel = bazel_9;
   bazelTargets = [ "generator:protoc-gen-js" ];
   bazelBuildFlags = lib.optionals stdenv.cc.isClang [
     "--cxxopt=-x"
@@ -45,11 +56,7 @@ buildBazelPackage' rec {
   };
 
   fetchAttrs = {
-    preInstall = ''
-      rm -rv "$bazelOut/external/host_platform"
-    '';
-
-    hash = "sha256-znkwUs984vbinz/BLo1uxQ+PvxkpXo719lJu4TD1Vmg=";
+    hash = "sha256-hcr4S2bTSyYakRZ7jI1IKXGJaIWQOKuj/ywXv35gq0Q=";
   };
 
   buildAttrs.installPhase = ''
@@ -69,6 +76,6 @@ buildBazelPackage' rec {
       bsd3
     ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hzeller ];
   };
 }
