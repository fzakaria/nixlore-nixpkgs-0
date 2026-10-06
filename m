From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] mozcdic-ut-jawiki: 0-unstable-2024-10-12 -> 0-unstable-2026-10-02
Date: Tue, 06 Oct 2026 05:08:50 +0000
Message-ID: <570751.patch.b51835320cc8@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/b51835320cc8d0bb210e56de8af0dc892e4b25b5
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
index f7f3cb075a51..6cf95a3782a6 100644
--- a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-jawiki";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-jawiki";
-    rev = "a91b76a05c4187420e46ead1cc70c2267148004b";
-    hash = "sha256-EuMxFSiwSFkcpetsQpuQU6yjX4BhSmS1LbVuLacw4w0=";
+    rev = "57af6adefedab262c295c4bfff71a89902cbe05c";
+    hash = "sha256-UFyk0rjp+G4zGIdQy+qemg8K86XJH7WU0LcPBZbk/5I=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-jawiki.txt.tar.bz2
+    install -Dt $out mozcdic-ut-jawiki.txt.bz2
 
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
