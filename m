From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] bluebubbles: modernize
Date: Sun, 13 Sep 2026 16:10:49 +0000
Message-ID: <562933.patch.5d1b9a19d6ba@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/5d1b9a19d6bad081f64c266bf8e5fb8bb8738c65
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluebubbles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 88a601023d1a..090c55cf9f7f 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -26,14 +26,14 @@ let
     };
   };
 in
-flutter344.buildFlutterApplication rec {
+flutter344.buildFlutterApplication (finalAttrs: {
   pname = "bluebubbles";
   version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "BlueBubblesApp";
     repo = "bluebubbles-app";
-    tag = "v${version}+91";
+    tag = "v${finalAttrs.version}+91";
     hash = "sha256-NYX30yt7cFlhTQKLKzYKEjaA4ZKLNWg5HuKSgQiZIDM=";
   };
 
@@ -107,4 +107,4 @@ flutter344.buildFlutterApplication rec {
       zacharyweiss
     ];
   };
-}
+})
