From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsd2dsl: fix build with boost 1.89
Date: Fri, 08 May 2026 14:12:26 +0000
Message-ID: <518070.patch.0d8ad9a1ee9f@nixpkgs.nixlore.dev>
In-Reply-To: <518070@nixpkgs.nixlore.dev>
References: <518070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518070/commits/0d8ad9a1ee9f9169440216bf627e30c1fa50083f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsd2dsl/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lsd2dsl/package.nix b/pkgs/by-name/ls/lsd2dsl/package.nix
index 6a7179a7f1c3..bc6b740d0713 100644
--- a/pkgs/by-name/ls/lsd2dsl/package.nix
+++ b/pkgs/by-name/ls/lsd2dsl/package.nix
@@ -35,7 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt --replace "-Werror" ""
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "-Werror" "" \
+      --replace-fail 'COMPONENTS system program_options' 'COMPONENTS program_options'
+    substituteInPlace lib/common/CMakeLists.txt lib/duden/CMakeLists.txt lib/lingvo/CMakeLists.txt \
+      --replace-fail 'Boost::system' ""
   '';
 
   nativeBuildInputs = [
