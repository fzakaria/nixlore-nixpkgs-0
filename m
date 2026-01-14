From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.138.0 -> 1.139.0
Date: Wed, 14 Jan 2026 02:29:53 +0000
Message-ID: <479911.patch.79df00beb585@nixpkgs.nixlore.dev>
In-Reply-To: <479911@nixpkgs.nixlore.dev>
References: <479911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479911/commits/79df00beb585d39acc8032a14a93c9bce479135f
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/circt-llvm.nix | 1 +
 pkgs/by-name/ci/circt/package.nix    | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/circt-llvm.nix b/pkgs/by-name/ci/circt/circt-llvm.nix
index 110d88f2af58..706171fcd5de 100644
--- a/pkgs/by-name/ci/circt/circt-llvm.nix
+++ b/pkgs/by-name/ci/circt/circt-llvm.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation {
 
     for file in "$out"/bin/* "$lib"/lib/*.dylib; do
       if [ -L "$file" ]; then continue; fi
+      if [[ "$file" == *.py ]]; then continue; fi
       echo "$file: fixing dylib references"
       # note that -id does nothing on binaries
       install_name_tool -id "$file" "''${flags[@]}" "$file"
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 07bb945880d5..ecd37191a65a 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -27,12 +27,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.138.0";
+  version = "1.139.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-yx6sk6FO7MHNuRFBMhOXTSjtDQ0B6XyhGHb4uHSXx/8=";
+    hash = "sha256-Yj9BqmmotIaTUHIUslaOmRXYC4ujQ9GNjEmaAfLgLgU=";
     fetchSubmodules = true;
   };
 
