From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arandr: make xrandr a propagated build input
Date: Fri, 02 Jan 2026 13:05:13 +0000
Message-ID: <476233.patch.0b5e7f235efa@nixpkgs.nixlore.dev>
In-Reply-To: <476233@nixpkgs.nixlore.dev>
References: <476233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476233/commits/0b5e7f235efa79a17d7de9e136cac13c6c833707
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it's required for the application to function at run time
---
 pkgs/by-name/ar/arandr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index e1384ce83682..825959066533 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -39,10 +39,13 @@ buildPythonApplication rec {
     wrapGAppsHook3
   ];
 
+  propagatedBuildInputs = [
+    xrandr
+  ];
+
   buildInputs = [
     gsettings-desktop-schemas
     gtk3
-    xrandr
   ];
 
   build-system = [ setuptools ];
