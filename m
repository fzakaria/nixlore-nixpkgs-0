From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] fizz: 2025.04.21.00 -> 2025.09.15.00
Date: Fri, 12 Sep 2025 20:53:23 +0000
Message-ID: <442473.patch.279045b5d45c@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473/commits/279045b5d45c43875af406ce2b01d04b6ee372f1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookincubator/fizz/compare/v2025.04.21.00...v2025.09.15.00

Changelog: https://github.com/facebookincubator/fizz/releases/tag/v2025.09.15.00
---
 pkgs/by-name/fi/fizz/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index b100518c0e0d..b56562148195 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -13,6 +13,7 @@
   zstd,
   gflags,
   libevent,
+  darwinMinVersionHook,
 
   folly,
   libsodium,
@@ -25,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2025.04.21.00";
+  version = "2025.09.15.00";
 
   outputs = [
     "bin"
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-khaUbxcD8+9zznH0DE/BpweZeDKafTnr4EqPbmOpckU=";
+    hash = "sha256-8j8Nt8XCbMGui7bELhvP+o8E2bqYobkXLhvZVkzCMzU=";
   };
 
   patches = [
@@ -56,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
     gflags
     libevent
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (darwinMinVersionHook "13.3")
   ];
 
   propagatedBuildInputs = [
