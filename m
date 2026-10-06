From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] mozcdic-ut-skk-jisyo: 0-unstable-2024-10-12 -> 0-unstable-2026-04-19
Date: Tue, 06 Oct 2026 05:08:54 +0000
Message-ID: <570751.patch.74eb91d88a72@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/74eb91d88a726400dfd33c21596df8f7df37d4f3
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
index d4a5e5c4ea1e..57610a4f1871 100644
--- a/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-skk-jisyo";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2026-04-19";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-skk-jisyo";
-    rev = "f34f5801b1f29cff34633e4a03b887702f98ed54";
-    hash = "sha256-W5ZZDSKvN5fLsFyrEKGMQl/S4q9WGLmewPqofztOPe0=";
+    rev = "7c02e535bd6d999a715a53b58c3366f2401bfb7f";
+    hash = "sha256-Ew8mzdhQHzCHSkwo9HzPKduSPrH0BZx/YNEsoOPLe3I=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-skk-jisyo.txt.tar.bz2
+    install -Dt $out mozcdic-ut-skk-jisyo.txt.bz2
 
     runHook postInstall
   '';
@@ -40,8 +40,5 @@ stdenvNoCC.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
-    # this does not need to be separately built
-    # it only provides some zip files
-    hydraPlatforms = [ ];
   };
 }
