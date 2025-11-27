From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-sws-extension: enable Groove data, move source
Date: Thu, 27 Nov 2025 04:50:53 +0000
Message-ID: <465495.patch.4e520db53a7e@nixpkgs.nixlore.dev>
In-Reply-To: <465495@nixpkgs.nixlore.dev>
References: <465495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465495/commits/4e520db53a7e1f7b5937103de32306f8e898ac27
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/reaper-sws-extension/darwin.nix        | 38 ++++++++-----------
 .../by-name/re/reaper-sws-extension/linux.nix |  4 ++
 2 files changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/re/reaper-sws-extension/darwin.nix b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
index dc84ddba15ff..52617da0443a 100644
--- a/pkgs/by-name/re/reaper-sws-extension/darwin.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
@@ -4,6 +4,7 @@
   pname,
   version,
   meta,
+  undmg,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -12,34 +13,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     version
     meta
     ;
-  srcs =
-
-    let
-      plugin = fetchurl {
-        url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/reaper_sws-arm64.dylib";
-        hash = "sha256-jmuob0qslYhxiE2ShfTwY4RJAKBLJSUb+VBEM0sQPbo=";
-      };
-    in
-    [
-      plugin
-      (fetchurl {
-        url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python64.py";
-        hash = "sha256-GDlvfARg1g5oTH2itEug6Auxr9iFlPDdGueInGmHqSI=";
-      })
-      (fetchurl {
-        url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python32.py";
-        hash = "sha256-np2r568csSdIS7VZHDASroZlXhpfxXwNn0gROTinWU4=";
-      })
+  src = fetchurl {
+    urls = [
+      "https://www.sws-extension.org/download/featured/sws-${finalAttrs.version}-Darwin-arm64.dmg"
+      "https://www.sws-extension.org/download/old/sws-${finalAttrs.version}-Darwin-arm64.dmg"
     ];
+    hash = "sha256-AzOLBgh3WECqbFHMTZ4EBGNLpAleXFJT2USzh7pDkQA=";
+  };
 
-  unpackCmd = ''
-    cp $curSrc $(stripHash $curSrc)
-  '';
+  nativeBuildInputs = [ undmg ];
+  sourceRoot = ".";
 
   installPhase = ''
     runHook preInstall
-    install -D -t $out/Scripts *.py
-    install -D -t $out/UserPlugins *.dylib
+
+    mkdir -p $out/Data
+    cp -r Grooves $out/Data
+    install -D *.py -t $out/Scripts
+    install -D *.dylib -t $out/UserPlugins
+
     runHook postInstall
   '';
 })
diff --git a/pkgs/by-name/re/reaper-sws-extension/linux.nix b/pkgs/by-name/re/reaper-sws-extension/linux.nix
index 983b08d5699d..616ca832cb8a 100644
--- a/pkgs/by-name/re/reaper-sws-extension/linux.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/linux.nix
@@ -41,4 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
   ];
 
+  postInstall = ''
+    # This is excluded from the standard build for some reason, but we want this
+    cmake --install . --component grooves
+  '';
 })
