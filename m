From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/93] obs-studio-plugins.obs-advanced-masks: 1.1.0 -> 1.6.1
Date: Thu, 26 Nov 2026 10:36:50 +0000
Message-ID: <593545.patch.2fb995cc687c@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/2fb995cc687cd800db22fe04f341f1fb94bb2e50
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-advanced-masks.nix | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
index d0f0947c22ca..15dc5983726f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
@@ -4,33 +4,41 @@
   fetchFromGitHub,
   obs-studio,
   cmake,
+  curl,
+  nlohmann_json,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
   pname = "obs-advanced-masks";
-  version = "1.1.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-advanced-masks";
     tag = "v${version}";
-    hash = "sha256-NtmOWKk3eZeRa3TvclZpg4sj8lbOoY8hUhxs1z6kEW4=";
+    hash = "sha256-WlFLlVXrxCYVE4SxvwemjgMZXI8NGshl/sX7034qYK8=";
   };
 
   buildInputs = [
+    curl
     obs-studio
+    qt6.qtbase
+    qt6.qtsvg
   ];
 
   nativeBuildInputs = [
     cmake
   ];
 
-  postInstall = ''
-    rm -rf "$out/share"
-    mkdir -p "$out/share/obs"
-    mv "$out/data/obs-plugins" "$out/share/obs"
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+    # Use our nlohmann_json instead of downloading it at configure time
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+  ];
+
+  dontWrapQtApps = true;
 
   meta = {
     description = "Advanced Masking Plugin for OBS";
