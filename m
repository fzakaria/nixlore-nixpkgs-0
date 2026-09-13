From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/39] intiface: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:37 +0000
Message-ID: <562933.patch.37239292bd87@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/37239292bd8748797cc336299b3a7a41ee02663f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intiface-central/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index a8f6436ace13..3ad6d78cd18a 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -154,7 +154,11 @@ flutter347.buildFlutterApplication {
   '';
 
   # without this, only the splash screen will be shown
-  extraWrapProgramArgs = "--set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR $out/app/intiface-central/lib";
+  extraWrapProgramArgs = [
+    "--set"
+    "FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR"
+    "$out/app/intiface-central/lib"
+  ];
 
   postInstall = ''
     install -Dm644 $out/app/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png $out/share/icons/hicolor/512x512/apps/intiface-central.png
