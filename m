From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caps2esc: fix build with CMake 4
Date: Wed, 08 Oct 2025 07:48:15 +0000
Message-ID: <449805.patch.90ec29ca15d5@nixpkgs.nixlore.dev>
In-Reply-To: <449805@nixpkgs.nixlore.dev>
References: <449805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449805/commits/90ec29ca15d535474b7c7e27aa417c3b5b7ef6f7
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/interception-tools/caps2esc.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix b/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
index 6e9b8f32800a..a75cb754f201 100644
--- a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
+++ b/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   cmake,
 }:
 
@@ -16,7 +17,12 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     hash = "sha256-gPFElAixiDTTwcl2XKM7MbTkpRrg8ToO5K7H8kz3DHk=";
   };
-
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.com/interception/linux/plugins/caps2esc/-/commit/47ea8022df47b23d5d9603f9fe71b3715e954e4c.patch";
+      sha256 = "sha256-lB+pDwmFWW1fpjOPC6GLpxvrs87crDCNk1s9KnfrDD4=";
+    })
+  ];
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
