From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/39] simple-live-app: use finalAttrs
Date: Sun, 13 Sep 2026 16:10:48 +0000
Message-ID: <562933.patch.4077743c42fc@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/4077743c42fc234ffb7ed60b8e3fdaf906f04cdf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-live-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 5898181e7fdc..6b91f59c5c4c 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -8,18 +8,18 @@
   copyDesktopItems,
 }:
 
-flutter332.buildFlutterApplication rec {
+flutter332.buildFlutterApplication (finalAttrs: {
   pname = "simple-live-app";
   version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "xiaoyaocz";
     repo = "dart_simple_live";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6kEty4QZZQW3Xzz4213ThC4FF+quMNE4oAuZ1limxFg=";
   };
 
-  sourceRoot = "${src.name}/simple_live_app";
+  sourceRoot = "${finalAttrs.src.name}/simple_live_app";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -64,4 +64,4 @@ flutter332.buildFlutterApplication rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
