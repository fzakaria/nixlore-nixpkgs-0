From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprland: 2.4.7 -> 2.5.0
Date: Thu, 04 Dec 2025 11:47:12 +0000
Message-ID: <467810.patch.90e27e0da17c@nixpkgs.nixlore.dev>
In-Reply-To: <467810@nixpkgs.nixlore.dev>
References: <467810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467810/commits/90e27e0da17c55184b832c6c5a863a5eba972735
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprland/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index 2a7762fded35..27699d68bda7 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
   nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "pyprland";
-  version = "2.4.7";
+  version = "2.5.0";
   format = "pyproject";
 
   disabled = python3Packages.pythonOlder "3.10";
@@ -17,19 +16,9 @@ python3Packages.buildPythonApplication rec {
     owner = "hyprland-community";
     repo = "pyprland";
     tag = version;
-    hash = "sha256-rtAw6tdZY0BKb6Qjk/LHYYMB9nCPzkmw95wdjhJ191s=";
+    hash = "sha256-k/7Z5QGRIpGZjPeO1Em3wYcX27nxR0V2UeKZaPwAM40=";
   };
 
-  patches = [
-    # Remove this patch from versions higher than 2.4.7-17.
-    # Fixes integration with pyprland 0.52.0+.
-    (fetchpatch {
-      url = "https://github.com/hyprland-community/pyprland/commit/21c0479a52df41f15bb798e28f67daab8b1ad0e3.patch";
-      hash = "sha256-QwEGdraSZmz9goCBTKQLArqQse1TP8b188uiIISshWc=";
-      includes = [ "pyprland/plugins/pyprland.py" ];
-    })
-  ];
-
   nativeBuildInputs = with python3Packages; [ poetry-core ];
 
   propagatedBuildInputs = with python3Packages; [ aiofiles ];
