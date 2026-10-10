From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stockfish: 18.0 -> 19.0
Date: Sat, 10 Oct 2026 06:31:43 +0000
Message-ID: <572366.patch.6bb365f18b3c@nixpkgs.nixlore.dev>
In-Reply-To: <572366@nixpkgs.nixlore.dev>
References: <572366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572366/commits/6bb365f18b3c7b4df4384c060c880a94dbb95459
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/official-stockfish/Stockfish/compare/sf_18...sf_19

Release: https://github.com/official-stockfish/Stockfish/releases/tag/sf_19

Also updates updateScript as required in fishnet: aee0feed85314800372d9d243ca75425c477163a
---
 pkgs/by-name/st/stockfish/package.nix | 34 ++++++++++-----------------
 pkgs/by-name/st/stockfish/update.bash | 18 ++++----------
 2 files changed, 17 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/st/stockfish/package.nix b/pkgs/by-name/st/stockfish/package.nix
index 06bba69c1a84..1143216ad89d 100644
--- a/pkgs/by-name/st/stockfish/package.nix
+++ b/pkgs/by-name/st/stockfish/package.nix
@@ -30,38 +30,30 @@ let
     else
       "unknown";
 
-  # These files can be found in src/evaluate.h
-  nnueBigFile = "nn-c288c895ea92.nnue";
-  nnueBigHash = "sha256-wojIleqSRCnqkJLj82srPB8A8qOkx1n/flfnnjtD5Kc=";
-  nnueBig = fetchurl {
-    name = nnueBigFile;
-    url = "https://tests.stockfishchess.org/api/nn/${nnueBigFile}";
-    hash = nnueBigHash;
-  };
-  nnueSmallFile = "nn-37f18f62d772.nnue";
-  nnueSmallHash = "sha256-N/GPYtdy8xB+HWqso4mMEww8hvKrY+ZVX7vKIGNaiZ0=";
-  nnueSmall = fetchurl {
-    name = nnueSmallFile;
-    url = "https://tests.stockfishchess.org/api/nn/${nnueSmallFile}";
-    hash = nnueSmallHash;
+  # This file can be found in src/evaluate.h
+  nnueFile = "nn-1a298aa575a0.nnue";
+  nnueHash = "sha256-GimKpXWghUNNKQJ5eNw2hn/pxbzqk3ZlS3qOuh5S38I=";
+  nnue = fetchurl {
+    name = nnueFile;
+    url = "https://tests.stockfishchess.org/api/nn/${nnueFile}";
+    hash = nnueHash;
   };
 in
 
 stdenv.mkDerivation rec {
   pname = "stockfish";
-  version = "18";
+  version = "19";
 
   src = fetchFromGitHub {
     owner = "official-stockfish";
     repo = "Stockfish";
     tag = "sf_${version}";
-    hash = "sha256-J9E0fJeUemKh1mAPJ5PjZ3kmXqAc1Ec3dG5sfzvhuGo=";
+    hash = "sha256-4sRJb8zYhbkuIsI6pOcfH6ZIotXBp7k1kHlxL8jk3vQ=";
   };
 
   postUnpack = ''
     sourceRoot+=/src
-    cp "${nnueBig}" "$sourceRoot/${nnueBigFile}"
-    cp "${nnueSmall}" "$sourceRoot/${nnueSmallFile}"
+    cp "${nnue}" "$sourceRoot/${nnueFile}"
   '';
 
   makeFlags = [
@@ -95,10 +87,8 @@ stdenv.mkDerivation rec {
         runtimeEnv = {
           PNAME = pname;
           PKG_FILE = toString ./package.nix;
-          NNUE_BIG_FILE = nnueBigFile;
-          NNUE_BIG_HASH = nnueBigHash;
-          NNUE_SMALL_FILE = nnueSmallFile;
-          NNUE_SMALL_HASH = nnueSmallHash;
+          NNUE_FILE = nnueFile;
+          NNUE_HASH = nnueHash;
         };
         text = builtins.readFile ./update.bash;
       }))
diff --git a/pkgs/by-name/st/stockfish/update.bash b/pkgs/by-name/st/stockfish/update.bash
index 6e1ecfc525e2..3d2aaabcd9a0 100644
--- a/pkgs/by-name/st/stockfish/update.bash
+++ b/pkgs/by-name/st/stockfish/update.bash
@@ -1,20 +1,12 @@
 new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)"
-new_nnue_big_file="$(grep --perl-regexp --only-matching 'EvalFileDefaultNameBig "\Knn-(\w+).nnue' "$new_src/src/evaluate.h")"
-new_nnue_small_file="$(grep --perl-regexp --only-matching 'EvalFileDefaultNameSmall "\Knn-(\w+).nnue' "$new_src/src/evaluate.h")"
-new_nnue_big_hash="$(
+new_nnue_file="$(grep --perl-regexp --only-matching 'EvalFileDefaultName "\Knn-(\w+).nnue' "$new_src/src/evaluate.h")"
+new_nnue_hash="$(
     nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
-        nix-prefetch-url --type sha256 "https://tests.stockfishchess.org/api/nn/$new_nnue_big_file"
-    )"
-)"
-new_nnue_small_hash="$(
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
-        nix-prefetch-url --type sha256 "https://tests.stockfishchess.org/api/nn/$new_nnue_small_file"
+        nix-prefetch-url --type sha256 "https://tests.stockfishchess.org/api/nn/$new_nnue_file"
     )"
 )"
 
 pkg_body="$(<"$PKG_FILE")"
-pkg_body="${pkg_body//"$NNUE_BIG_FILE"/"$new_nnue_big_file"}"
-pkg_body="${pkg_body//"$NNUE_BIG_HASH"/"$new_nnue_big_hash"}"
-pkg_body="${pkg_body//"$NNUE_SMALL_FILE"/"$new_nnue_small_file"}"
-pkg_body="${pkg_body//"$NNUE_SMALL_HASH"/"$new_nnue_small_hash"}"
+pkg_body="${pkg_body//"$NNUE_FILE"/"$new_nnue_file"}"
+pkg_body="${pkg_body//"$NNUE_HASH"/"$new_nnue_hash"}"
 echo "$pkg_body" >"$PKG_FILE"
