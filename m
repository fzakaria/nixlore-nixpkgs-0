From: "Daniel Green" <daniel.green@lowrisc.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemc: Remove CXX_STANDARD pin for systemc - latest version is compatible with GCC16 default C++20
Date: Fri, 02 Oct 2026 11:12:58 +0000
Message-ID: <569405.patch.7f03a357c3f7@nixpkgs.nixlore.dev>
In-Reply-To: <569405@nixpkgs.nixlore.dev>
References: <569405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569405/commits/7f03a357c3f71c4c6581c9ddc9b7d78e6998519d
X-GitHub-Login: DanielG-lowRISC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemc/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/sy/systemc/package.nix b/pkgs/by-name/sy/systemc/package.nix
index 6bb45b8d99bb..75231eaa3b23 100644
--- a/pkgs/by-name/sy/systemc/package.nix
+++ b/pkgs/by-name/sy/systemc/package.nix
@@ -18,12 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [
-    # Undefined reference to the sc_core::sc_api_version_2_3_4_XXX
-    # https://github.com/accellera-official/systemc/issues/21
-    "-DCMAKE_CXX_STANDARD=17"
-  ];
-
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   meta = {
