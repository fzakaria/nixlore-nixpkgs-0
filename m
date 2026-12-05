From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] commet-chat: correctly treat flutterBuildFlags as an array
Date: Sat, 05 Dec 2026 23:04:00 +0000
Message-ID: <598128.patch.2c63c9bc27ae@nixpkgs.nixlore.dev>
In-Reply-To: <598128@nixpkgs.nixlore.dev>
References: <598128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598128/commits/2c63c9bc27ae3d1af09e29c21e63ae6550e03586
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commet-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
index 3795b95b90a5..6906e86fa027 100644
--- a/pkgs/by-name/co/commet-chat/package.nix
+++ b/pkgs/by-name/co/commet-chat/package.nix
@@ -125,7 +125,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
   ];
 
   preBuild = ''
-    export flutterBuildFlags="$flutterBuildFlags --dart-define=GIT_HASH=$(cat ../GIT_HASH)"
+    flutterBuildFlags+=("--dart-define=GIT_HASH=$(cat ../GIT_HASH)")
 
     packageRun intl_utils -e generate
     dart run --packages=.dart_tool/package_config.json scripts/codegen.dart
