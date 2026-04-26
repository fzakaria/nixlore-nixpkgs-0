From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] buildbox: 1.3.54 -> 1.4.0
Date: Sun, 26 Apr 2026 11:47:39 +0000
Message-ID: <513678.patch.6761439ceb1a@nixpkgs.nixlore.dev>
In-Reply-To: <513678@nixpkgs.nixlore.dev>
References: <513678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513678/commits/6761439ceb1ac997fe668e4c5368edea2063efee
X-GitHub-Login: AngelPone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains a dependency change from `glog` -> `abseil-cpp`, which
@r-ryantm would fail to do automatically.

Therefore, this commit uprevs and fixes the package manually.

(cherry picked from commit eb3b323912638a922e1cf4c5285ef8c5f9e1d249)
---
 pkgs/by-name/bu/buildbox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 1b3513cb66cf..cd9ef119ae58 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -11,7 +11,7 @@
   gbenchmark,
   gtest,
   protobuf,
-  glog,
+  abseil-cpp,
   nlohmann_json,
   zlib,
   openssl,
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.3.54";
+  version = "1.4.0";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-5IJHXgDeedh0FMxupokB0BRo0ZrchEo/Lba6ifeeFBg=";
+    hash = "sha256-yZux8uXjv9kQPGGL+y0p+1pURauFHhLpCAfjvOVMGmg=";
   };
 
   nativeBuildInputs = [
@@ -40,11 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    abseil-cpp
     bubblewrap
     curl
     fuse3
     gbenchmark
-    glog
     grpc
     gtest
     libuuid
