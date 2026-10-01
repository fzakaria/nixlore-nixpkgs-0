From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemc: build with the compiler default C++ standard
Date: Thu, 01 Oct 2026 08:23:27 +0000
Message-ID: <568935.patch.7eb4eac6ce4c@nixpkgs.nixlore.dev>
In-Reply-To: <568935@nixpkgs.nixlore.dev>
References: <568935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568935/commits/7eb4eac6ce4cccaffb5280510b64570a44324543
X-GitHub-Login: karstx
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
