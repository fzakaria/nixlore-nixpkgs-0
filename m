From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] faust2: 2.81.10 -> 2.83.1, unpin LLVM
Date: Thu, 18 Dec 2025 07:13:18 +0000
Message-ID: <471911.patch.c03b6945e676@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911/commits/c03b6945e6761148eeeb5e9bf87d2b8549c92272
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index a6f23962d367..3eba50a9e712 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   pkg-config,
   cmake,
-  llvm_18, # does not build with 19+ due to API changes
+  llvm,
   emscripten,
   openssl,
   libsndfile,
@@ -24,13 +24,13 @@
 
 let
 
-  version = "2.81.10";
+  version = "2.83.1";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     tag = version;
-    hash = "sha256-xmaZY1jFIZQjWlQkJ+uHC4tY4pFPLJ+fKSbktIZkBFI=";
+    hash = "sha256-DojqKLoGb6aGpqpeTAXyLFsbWs/UgYr9nA+JMGa712A=";
     fetchSubmodules = true;
   };
 
@@ -65,7 +65,7 @@ let
         which
       ];
       buildInputs = [
-        llvm_18
+        llvm
         emscripten
         openssl
         libsndfile
@@ -81,7 +81,7 @@ let
 
       preConfigure = ''
         # include llvm-config in path
-        export PATH="${lib.getDev llvm_18}/bin:$PATH"
+        export PATH="${lib.getDev llvm}/bin:$PATH"
         cd build
 
       ''
