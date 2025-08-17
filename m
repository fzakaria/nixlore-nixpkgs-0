From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] odin2: 2.3.4 -> 2.4.1
Date: Sun, 17 Aug 2025 09:05:21 +0000
Message-ID: <434419.patch.95c35d1b3514@nixpkgs.nixlore.dev>
In-Reply-To: <434419@nixpkgs.nixlore.dev>
References: <434419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434419/commits/95c35d1b35147f0973f9139046e4385359a7fda8
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin2/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 602d7ce38962..b3f080ea8eb2 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -20,21 +20,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin2";
-  version = "2.3.4";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "TheWaveWarden";
     repo = "odin2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-N96Nb7G6hqfh8DyMtHbttl/fRZUkS8f2KfPSqeMAhHY=";
+    hash = "sha256-j/rZvBNBTDo2vwESXbGIXR89PHOI1HK8hvzV7y6dJHI=";
   };
 
-  postPatch = ''
-    sed '1i#include <utility>' -i \
-      libs/JUCELV2/modules/juce_gui_basics/windows/juce_ComponentPeer.h # gcc12
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -64,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  # JUCE wants to write to $HOME/.{lv2,vst3}
+  preConfigure = ''
+    export HOME="$TMPDIR"
+  '';
+
   cmakeFlags = [
     "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
     "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
