From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] gnuradio: modernize src, version and meta
Date: Wed, 07 Oct 2026 13:45:17 +0000
Message-ID: <571327.patch.a99db025e399@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/a99db025e3997771235b7161ccb212fb522a2cb1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 41 ++++++++------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 71f562155bd3..785958b63234 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -44,14 +44,9 @@
   # Features available to override, the list of them is in featuresInfo. They
   # are all turned on by default.
   features ? { },
-  # If one wishes to use a different src or name for a very custom build
-  overrideSrc ? { },
-  pname ? "gnuradio",
-  version ? "3.10.12.0",
 }:
 
 let
-  sourceSha256 = "sha256-489Pc6z6Ha7jkTzZSEArDQJGkWdWRDIn1uhfFyLLiCo=";
   featuresInfo = {
     # Needed always
     basic = {
@@ -279,26 +274,19 @@ let
     };
   };
   hasFeature = feat: (if builtins.hasAttr feat features then features.${feat} else true);
-  versionAttr = {
-    major = builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
-    minor = builtins.elemAt (lib.splitVersion version) 2;
-    patch = builtins.elemAt (lib.splitVersion version) 3;
-  };
   cross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-  src =
-    if overrideSrc != { } then
-      overrideSrc
-    else
-      fetchFromGitHub {
-        repo = "gnuradio";
-        owner = "gnuradio";
-        rev = "v${version}";
-        sha256 = sourceSha256;
-      };
+  pname = "gnuradio";
+  version = "3.10.12.0";
+
+  src = fetchFromGitHub {
+    owner = "gnuradio";
+    repo = "gnuradio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-489Pc6z6Ha7jkTzZSEArDQJGkWdWRDIn1uhfFyLLiCo=";
+  };
 
   patches = [
     # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
@@ -382,12 +370,16 @@ stdenv.mkDerivation (finalAttrs: {
     # Inherit functions and Nix attribute sets
     inherit
       hasFeature
-      versionAttr
       features
       featuresInfo
       ;
-    gnuradioOlder = lib.versionOlder versionAttr.major;
-    gnuradioAtLeast = lib.versionAtLeast versionAttr.major;
+    versionAttr = {
+      major = lib.versions.majorMinor finalAttrs.version;
+      minor = lib.versions.patch finalAttrs.version;
+      patch = lib.elemAt (lib.splitVersion finalAttrs.version) 3;
+    };
+    gnuradioOlder = lib.versionOlder finalAttrs.passthru.versionAttr.major;
+    gnuradioAtLeast = lib.versionAtLeast finalAttrs.passthru.versionAttr.major;
   }
   // lib.optionalAttrs (hasFeature "gr-qtgui") {
     qt = qt5;
@@ -472,6 +464,7 @@ stdenv.mkDerivation (finalAttrs: {
       real-world radio systems.
     '';
     homepage = "https://www.gnuradio.org";
+    changelog = "https://github.com/gnuradio/gnuradio/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
