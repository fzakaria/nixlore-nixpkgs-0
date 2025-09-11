From: "Emil J. Tywoniak" <emil@tywoniak.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: 0.55 -> 0.57
Date: Thu, 11 Sep 2025 15:50:47 +0000
Message-ID: <442072.patch.119dd019ee7d@nixpkgs.nixlore.dev>
In-Reply-To: <442072@nixpkgs.nixlore.dev>
References: <442072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442072/commits/119dd019ee7de47e5f9130e3fcd5d328c4dcddb1
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index de1b7f3f5227..abf43f78390f 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -87,13 +87,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
-  version = "0.55";
+  version = "0.57";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "yosys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GddNbAtH5SPm7KTa5kCm/vGq4xOczx+jCnOSQl55gUI=";
+    hash = "sha256-RrNxYR4JZra9u6lRhHMLnvgqD9jRPEtUnNL5Jm0zrcI=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -135,15 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   patches = [
-    # Backport fix amaranth code compilation
-    # TODO remove when updating to 0.56
-    # https://github.com/YosysHQ/yosys/pull/5182
-    (fetchpatch2 {
-      name = "treat-zero-width-constant-as-zero.patch";
-      url = "https://github.com/YosysHQ/yosys/commit/478b6a2b3fbab0fd4097b841914cbe8bb9f67268.patch";
-      hash = "sha256-KeLoZfkXMk2KIPN9XBQdqWqohywQONlWUIvrGwgphKs=";
-    })
     ./plugin-search-dirs.patch
+    # Remove when https://github.com/YosysHQ/yosys/pull/5337 included in release
     ./fix-clang-build.patch
   ];
 
