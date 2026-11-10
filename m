From: "Henri Markus Peurasaari" <fargate+github@posteo.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmc-cli: use standard library fetchers for env paths
Date: Tue, 10 Nov 2026 18:10:41 +0000
Message-ID: <586303.patch.a6df844588e5@nixpkgs.nixlore.dev>
In-Reply-To: <586303@nixpkgs.nixlore.dev>
References: <586303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586303/commits/a6df844588e51fa2da0c0babb06001d02e2affe5
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the possibility of dependency output unification breaking the package

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/tm/tmc-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
index 24173b14f01a..9933251068fa 100644
--- a/pkgs/by-name/tm/tmc-cli/package.nix
+++ b/pkgs/by-name/tm/tmc-cli/package.nix
@@ -43,9 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    LIBCLANG_PATH = "${libclang.lib}/lib";
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
     BORING_BSSL_PATH = boringssl;
-    BORING_BSSL_INCLUDE_PATH = "${boringssl.dev}/include";
+    BORING_BSSL_INCLUDE_PATH = "${lib.getDev boringssl}/include";
   };
 
   postPatch = ''
