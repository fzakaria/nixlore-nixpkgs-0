From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] mozcdic-ut-alt-cannadic: 0-unstable-2024-10-13 -> 0-unstable-2026-09-05
Date: Tue, 06 Oct 2026 05:08:48 +0000
Message-ID: <570751.patch.9e6e98e7859b@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/9e6e98e7859b166de217d45403c5b8f9b2558ef7
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix b/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
index 622f16ec23d0..02a84c0571c1 100644
--- a/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-alt-cannadic";
-  version = "0-unstable-2024-10-13";
+  version = "0-unstable-2026-09-05";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-alt-cannadic";
-    rev = "7f70e48a63735c781b6453977628e594bdd50d89";
-    hash = "sha256-R7qU2YNdeojuu4VTxH+M5Bvf8XAEvK6N8jPNz9MQqvU=";
+    rev = "e7230d7f6d9b72cb656a1eb23d2ccdb7c70d141f";
+    hash = "sha256-1+JjR8rAKtOa2lhMH3m8GKIz3UC8U7XVWelgXXn7310=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-alt-cannadic.txt.tar.bz2
+    install -Dt $out mozcdic-ut-alt-cannadic.txt.bz2
 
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
