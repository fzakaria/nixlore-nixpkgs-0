From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/52] scantpaper: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:46 +0000
Message-ID: <564645.patch.bb7ae89a2f0f@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/bb7ae89a2f0fb3d6395e74dba18bb073a6520973
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scantpaper/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index ae4aa42f20d5..082859afa152 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -31,19 +31,18 @@ let
   ];
 
 in
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
   version = "3.0.11";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "carygravel";
     repo = "scantpaper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6zjIEwDHdOIAIucV4T/zY10F80nQNOgnRkA+i2n7Sng=";
   };
 
-  pyproject = true;
-  strictDeps = true;
   __structuredAttrs = true;
 
   dontWrapGApps = true;
@@ -114,13 +113,13 @@ python3.pkgs.buildPythonApplication rec {
       $out/share/applications/org.scantpaper.desktop
   '';
 
-  meta = with lib; {
-    changelog = "https://github.com/carygravel/scantpaper/blob/${src.tag}/changelog.md";
+  meta = {
+    changelog = "https://github.com/carygravel/scantpaper/blob/${finalAttrs.src.tag}/changelog.md";
     description = "GUI to produce PDFs or DjVus from scanned documents";
     homepage = "https://github.com/carygravel/scantpaper";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ euxane ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ euxane ];
+    platforms = lib.platforms.linux;
     mainProgram = "scantpaper";
   };
-}
+})
