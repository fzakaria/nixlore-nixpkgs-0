From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binaryen: make doCheck test more correct
Date: Thu, 30 Jul 2026 02:56:09 +0000
Message-ID: <547287.patch.f41e5ca56e8a@nixpkgs.nixlore.dev>
In-Reply-To: <547287@nixpkgs.nixlore.dev>
References: <547287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547287/commits/f41e5ca56e8a864687780e038c51d762b6ed6ebe
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5
---
 pkgs/development/compilers/binaryen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 8bc21cff7a10..22ce5575fcfd 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   preConfigure = ''
-    if [ $doCheck -eq 1 ]; then
+    if [ -n "$doCheck" ]; then
       sed -i '/gtest/d' third_party/CMakeLists.txt
       rmdir test/spec/testsuite
       ln -s ${testsuite} test/spec/testsuite
