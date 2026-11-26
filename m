From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/93] obs-studio-plugins.obs-color-monitor: 0.9.6 -> 0.10.0
Date: Thu, 26 Nov 2026 10:36:54 +0000
Message-ID: <593545.patch.db054d9af0c0@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/db054d9af0c0f2157d41f6aec3772c366c89cbc4
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-color-monitor.nix   | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
index 1ee4883bc3ab..d7463a0b2d09 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
@@ -9,13 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-color-monitor";
-  version = "0.9.6";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "norihiro";
     repo = "obs-color-monitor";
     tag = finalAttrs.version;
-    hash = "sha256-2TjkPsudGwB2TNdfVnRqMiUQquAnCdBEmG9N9JLfewo=";
+    fetchSubmodules = true;
+    hash = "sha256-QXhFYZLo5TFReI6xsOwB0Ty+Jf9KaefWcCnjMiHJyno=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -24,12 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    mv $out/data $out/share/obs
-    rm -rf $out/obs-plugins
-  '';
+  cmakeFlags = [ (lib.cmakeFeature "QT_VERSION" "6") ];
 
   dontWrapQtApps = true;
 
