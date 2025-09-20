From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] love2d: attempt to fix non-deterministic build by moving libtool fix to postConfigure
Date: Sat, 20 Sep 2025 10:56:30 +0000
Message-ID: <444598.patch.63e217d5b9d4@nixpkgs.nixlore.dev>
In-Reply-To: <444598@nixpkgs.nixlore.dev>
References: <444598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444598/commits/63e217d5b9d43ca2d63ff88a3e1d439cf2c236be
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 513d4550e17f..b3796711248b 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -71,15 +71,18 @@ stdenv.mkDerivation rec {
 
   # Fix Darwin bundle/dylib linking and macOS function calls
   preBuild = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace libtool \
-      --replace "-bundle" "-dynamiclib" \
-      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
-
     substituteInPlace src/love.cpp \
       --replace "love::macosx::checkDropEvents()" "std::string(\"\")" \
       --replace "love::macosx::getLoveInResources()" "std::string(\"\")"
   '';
 
+  # Use a more deterministic approach for libtool fixes
+  postConfigure = lib.optionalString stdenv.isDarwin ''
+    # Fix libtool to use dynamiclib instead of bundle for Darwin
+    sed -i 's/-bundle/-dynamiclib/g' libtool
+    sed -i 's/-Wl,-bundle/-Wl,-dynamiclib/g' libtool
+  '';
+
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change ".libs/liblove-11.5.so" "$out/lib/liblove-11.5.so" "$out/bin/love"
   '';
