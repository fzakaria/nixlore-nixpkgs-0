From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update default.nix
Date: Sun, 24 May 2026 04:19:36 +0000
Message-ID: <523533.patch.b2d41d477dde@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/b2d41d477dde3bddc00d39acc8f2783dab1ee1a9
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index 76c20e1ff4f4..e0ef265df821 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -1,27 +1,22 @@
-# pkgs/development/compilers/jank/default.nix
 { lib, stdenv, fetchFromGitHub, llvmPackages, ... }:
 
 stdenv.mkDerivation rec {
   pname = "jank";
-  # Replace with the latest target version
-  version = "0.0.0";
+  version = "unstable-2026-05-22";
 
   src = fetchFromGitHub {
     owner = "jank-lang";
     repo = "jank";
-    rev = "v${version}";
-    # Temporarily use fakeHash to force Nix to output the correct hash during the first build
-    hash = lib.fakeHash;
+    rev = "86cd33b8edb7504209719f43391a185b84211a0c";
+    hash = "sha256-vZ/jTwGjoJsHsaOmgrPwUkUSXk8NGBpBkElg21oqB/U=";
   };
 
-  # jank requires LLVM and C++ build inputs
   buildInputs = [ llvmPackages.llvm ];
 
   meta = with lib; {
     description = "The native Clojure dialect hosted on LLVM";
     homepage = "https://jank-lang.org";
     license = licenses.mpl20;
-    # Add yourself as the maintainer
-    maintainers = [ maintainers.arik ];
+    maintainers = with maintainers; [ arik ];
   };
 }
