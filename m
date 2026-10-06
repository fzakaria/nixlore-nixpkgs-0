From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mozcdic-ut-neologd: 0-unstable-2024-10-12 -> 0-unstable-2026-04-19
Date: Tue, 06 Oct 2026 05:08:51 +0000
Message-ID: <570751.patch.b551a0ae66e7@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/b551a0ae66e7efe30fbaeef26bcfb9bf78f41d28
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-neologd/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix b/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
index 7ed7ef095446..73e7e908fb6a 100644
--- a/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-neologd/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-neologd";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2026-04-19";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-neologd";
-    rev = "d37f0514dd8c4057f2f94a92617ac7994ece3519";
-    hash = "sha256-Vj/5SNe5kC07qQRAOuqRZScoOpUXjLdX0JsakNm9tfk=";
+    rev = "d8307abf02b830b185c9320822cffa0d0787c54e";
+    hash = "sha256-N00QZ9p5loD/ld6D1BB85tK/rvarRylWVCJqpnz47Ck=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-neologd.txt.tar.bz2
+    install -Dt $out mozcdic-ut-neologd.txt.bz2
 
     runHook postInstall
   '';
@@ -37,8 +37,5 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
-    # this does not need to be separately built
-    # it only provides some zip files
-    hydraPlatforms = [ ];
   };
 }
