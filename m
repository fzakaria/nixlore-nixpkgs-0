From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] love2d: fix Darwin linking by using dynamiclib instead of bundle
Date: Sat, 20 Sep 2025 10:56:31 +0000
Message-ID: <444598.patch.fd823899f4a0@nixpkgs.nixlore.dev>
In-Reply-To: <444598@nixpkgs.nixlore.dev>
References: <444598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444598/commits/fd823899f4a0b8f85037fda67147f7dc67c05792
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix libtool to use -dynamiclib instead of -bundle for Darwin
- This resolves the 'can't link with bundle only dylibs' error
- Build now succeeds on Darwin/macOS
- Note: Still has non-deterministic build issue due to libtool modification
---
 pkgs/development/interpreters/love/11.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index b3796711248b..b1f989bcbf74 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -71,18 +71,16 @@ stdenv.mkDerivation rec {
 
   # Fix Darwin bundle/dylib linking and macOS function calls
   preBuild = lib.optionalString stdenv.isDarwin ''
+    # Fix libtool to use dynamiclib instead of bundle for Darwin
+    substituteInPlace libtool \
+      --replace "-bundle" "-dynamiclib" \
+      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
+    
     substituteInPlace src/love.cpp \
       --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
       --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
   '';
 
-  # Use a more deterministic approach for libtool fixes
-  postConfigure = lib.optionalString stdenv.isDarwin ''
-    # Fix libtool to use dynamiclib instead of bundle for Darwin
-    sed -i 's/-bundle/-dynamiclib/g' libtool
-    sed -i 's/-Wl,-bundle/-Wl,-dynamiclib/g' libtool
-  '';
-
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
   '';
