From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ios-deploy: fix build
Date: Tue, 02 Jun 2026 15:12:38 +0000
Message-ID: <527177.patch.fa0382eccd2a@nixpkgs.nixlore.dev>
In-Reply-To: <527177@nixpkgs.nixlore.dev>
References: <527177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527177/commits/fa0382eccd2a9b4c1fea5c1c8338d458540affb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16748537bbb4d2c5058cb48cdae745c842447a0f)
---
 pkgs/by-name/io/ios-deploy/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/ios-deploy/package.nix b/pkgs/by-name/io/ios-deploy/package.nix
index 21b6fc5b4f9c..ad7aed063795 100644
--- a/pkgs/by-name/io/ios-deploy/package.nix
+++ b/pkgs/by-name/io/ios-deploy/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  privateFrameworks = "/Library/Apple/System/Library/PrivateFrameworks";
+  privateFrameworks = "/System/Library/PrivateFrameworks";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ios-deploy";
@@ -23,9 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     awk '{ print "\""$0"\\n\""}' src/scripts/lldb.py >> src/ios-deploy/lldb.py.h
+    cp -RL ${privateFrameworks}/MobileDevice.framework MobileDevice.framework
     clang src/ios-deploy/ios-deploy.m \
       -framework Foundation \
-      -F${privateFrameworks} -framework MobileDevice \
+      -F. -framework MobileDevice \
       -o ios-deploy
 
     runHook postBuild
