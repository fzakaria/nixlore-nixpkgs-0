From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fbc: enable structuredAttrs
Date: Sun, 01 Nov 2026 13:54:52 +0000
Message-ID: <581768.patch.0bd9197ff920@nixpkgs.nixlore.dev>
In-Reply-To: <581768@nixpkgs.nixlore.dev>
References: <581768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581768/commits/0bd9197ff92016e388c670b662a8be419b14f87e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fbc/package.nix b/pkgs/by-name/fb/fbc/package.nix
index 0993ba7bfef4..d93c12521333 100644
--- a/pkgs/by-name/fb/fbc/package.nix
+++ b/pkgs/by-name/fb/fbc/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     make clean
 
     echo Compile patched host everything with previous patched stage
-    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
+    buildFlags+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
   '';
 
   installFlags = [
@@ -123,12 +123,14 @@ stdenv.mkDerivation rec {
 
     # Run check targets in series, else the logs are a mess
     for target in $checkTarget; do
-      make $target -j$checkJobs $makeFlags $checkFlags
+      make $target -j$checkJobs "''${makeFlags[@]}" "''${checkFlags[@]}"
     done
 
     runHook postCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.freebasic.net/";
     description = "Multi-platform BASIC Compiler";
