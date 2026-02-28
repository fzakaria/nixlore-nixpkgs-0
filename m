From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprland: 2.6.2 -> 3.1.0
Date: Sat, 28 Feb 2026 15:01:06 +0000
Message-ID: <495228.patch.fb657cf1ce7d@nixpkgs.nixlore.dev>
In-Reply-To: <495228@nixpkgs.nixlore.dev>
References: <495228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495228/commits/fb657cf1ce7d08ff5d96dbf7f0224d3c7e15cc1a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprland/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index cf81bc3dbb1f..2d2e87e8d7c0 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -7,21 +7,23 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyprland";
-  version = "2.6.2";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "pyprland";
     tag = finalAttrs.version;
-    hash = "sha256-jvdXytMnNrINNkSNljYFS9uomPmQ0g2Bnje/8YbsAv8=";
+    hash = "sha256-qayntjpE3WYBl6idfpwtvkEo61oHtc80uNEm0m4XA2o=";
   };
 
   nativeBuildInputs = with python3Packages; [ poetry-core ];
 
   propagatedBuildInputs = with python3Packages; [
     aiofiles
+    aiohttp
     pillow
+    questionary
   ];
   pythonRelaxDeps = [
     "aiofiles"
@@ -51,7 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "pyprland.plugins.lost_windows"
     "pyprland.plugins.magnify"
     "pyprland.plugins.monitors"
-    "pyprland.plugins.monitors_v0"
     "pyprland.plugins.pyprland"
     "pyprland.plugins.scratchpads"
     "pyprland.plugins.shift_monitors"
@@ -66,7 +67,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     mainProgram = "pypr";
-    description = "Hyperland plugin system";
+    description = "Hyprland plugin system including scratchpads";
     homepage = "https://github.com/hyprland-community/pyprland";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
