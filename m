From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] {libsForQt5,qt6Packages}.pyotherside: Try to fix qtquicktests on Darwin
Date: Fri, 27 Mar 2026 14:59:50 +0000
Message-ID: <504125.patch.99c94f59a7eb@nixpkgs.nixlore.dev>
In-Reply-To: <504125@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125/commits/99c94f59a7eb11fb00e19122dda59325d69dd6bc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, an Application Bundle is created for the qtquicktests binary. Patch the exec call to run the binary within the Bundle.
---
 pkgs/development/libraries/pyotherside/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
index 5e8ab41b8c65..33fe7ee169e0 100644
--- a/pkgs/development/libraries/pyotherside/default.nix
+++ b/pkgs/development/libraries/pyotherside/default.nix
@@ -27,6 +27,14 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace qtquicktests/run \
+      --replace-fail \
+        'exec ./qtquicktests' \
+        'exec ./${
+          if stdenv.hostPlatform.isDarwin then
+            "qtquicktests.app/Contents/MacOS/qtquicktests"
+          else
+            "qtquicktests"
+        }' \
       --replace-fail \
         '-plugins ../src' \
         '-plugins ../src -import $out/${qtbase.qtQmlPrefix} -import ${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}'
