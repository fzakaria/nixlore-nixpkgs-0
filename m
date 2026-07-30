From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binaryen: omit binaryen-unittests in non-cross too
Date: Thu, 30 Jul 2026 02:56:10 +0000
Message-ID: <547287.patch.2acf70a4e29b@nixpkgs.nixlore.dev>
In-Reply-To: <547287@nixpkgs.nixlore.dev>
References: <547287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547287/commits/2acf70a4e29bf7327a7a0e1630cc562d8d3e6086
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5
---
 pkgs/development/compilers/binaryen/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 22ce5575fcfd..8868590af83f 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -62,6 +62,14 @@ stdenv.mkDerivation rec {
     LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib python3 ../check.py $tests
   '';
 
+  # bin/binaryen-unittests is absent on cross builds which don't have doCheck,
+  # so delete it on non-cross builds too (thus removing gtest from the closure).
+  postInstall = ''
+    if [ -n "$doCheck" ]; then
+      rm "$out/bin/binaryen-unittests"
+    fi
+  '';
+
   tests = [
     "version"
     "wasm-opt"
