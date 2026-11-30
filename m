From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.inputstreamhelper: 0.6.1+matrix.1 -> 0.8.6
Date: Mon, 30 Nov 2026 19:39:59 +0000
Message-ID: <595752.patch.32a8cfa682e0@nixpkgs.nixlore.dev>
In-Reply-To: <595752@nixpkgs.nixlore.dev>
References: <595752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595752/commits/32a8cfa682e0973e50a26b15ff9be7d3935dc019
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.6.1 reads `arch` at the top level of the Widevine CDM manifest, which
newer CDMs list under `platforms`, so its Widevine check fails with
KeyError. 0.8.6 handles both layouts.

Drop the Python 3.12 patch; 0.8.6 includes it.
---
 .../video/kodi/addons/inputstreamhelper/default.nix  | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix b/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
index e097b7890cf7..f1f6bd1ee4a4 100644
--- a/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
+++ b/pkgs/applications/video/kodi/addons/inputstreamhelper/default.nix
@@ -3,26 +3,18 @@
   rel,
   buildKodiAddon,
   fetchzip,
-  fetchpatch,
   addonUpdateScript,
 }:
 buildKodiAddon rec {
   pname = "inputstreamhelper";
   namespace = "script.module.inputstreamhelper";
-  version = "0.6.1+matrix.1";
+  version = "0.8.6";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-v5fRikswmP+KVbxYibD0NbCK8leUnFbya5EtF1FmS0I=";
+    hash = "sha256-FpJ0TDJpRgZjRexwWSSK7B7q4JO5IOljswbQD4maKvg=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/emilsvennesson/script.module.inputstreamhelper/commit/af6adc16a0bee4921a827946b004ee070406ae37.patch";
-      hash = "sha256-901EyVeZUb0EMvxsEza95qFjTOZ7PDYyqHMRawPM5Zs=";
-    })
-  ];
-
   passthru = {
     pythonPath = "lib";
     updateScript = addonUpdateScript {
