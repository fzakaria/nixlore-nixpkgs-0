From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] mozcdic-ut-sudachidict: 0-unstable-2024-10-12 -> 0-unstable-2026-10-16
Date: Tue, 06 Oct 2026 05:08:55 +0000
Message-ID: <570751.patch.a4e32e666fb5@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/a4e32e666fb5b3b4116d5d0615c87ab549a81284
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix b/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
index f7eccc0b4062..a531fafbad9d 100644
--- a/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-sudachidict";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-sudachidict";
-    rev = "a807010ef3fdc9573a83f41594e9d79b969c3f80";
-    hash = "sha256-AGs/MleR/UMtVUDfxpE9clyD1uaI3SvTGFZInOo8ms0=";
+    rev = "13129ddebe1cb8eabb63feccbe157adec4e1de01";
+    hash = "sha256-RIOmVNh22aX1pty2kKFwDBYg57fs2pKYZ+jBNOPxgNg=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-sudachidict.txt.tar.bz2
+    install -Dt $out mozcdic-ut-sudachidict.txt.bz2
 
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
