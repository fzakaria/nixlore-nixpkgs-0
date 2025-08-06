From: "Aleksey Sidorov" <sauron1987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: fix cross-compilation by using host python
Date: Wed, 06 Aug 2025 13:40:48 +0000
Message-ID: <431462.patch.4ccc7c3197c6@nixpkgs.nixlore.dev>
In-Reply-To: <431462@nixpkgs.nixlore.dev>
References: <431462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431462/commits/4ccc7c3197c670baa2e76a1acbfcaade8746250b
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 6757fbcfd17c..adac56501409 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   nodejs,
   closurecompiler,
@@ -51,10 +50,14 @@ stdenv.mkDerivation rec {
     rev = version;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+  ];
   buildInputs = [
     nodejs
-    python3
   ];
 
   patches = [
