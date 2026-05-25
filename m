From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lufus: cleanup
Date: Mon, 25 May 2026 19:41:02 +0000
Message-ID: <524163.patch.891868a7c335@nixpkgs.nixlore.dev>
In-Reply-To: <524163@nixpkgs.nixlore.dev>
References: <524163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524163/commits/891868a7c33520d7d7da6f3bf92e8b607ad00d51
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index 5bb509796517..8b7cf99feeef 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -14,7 +14,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     owner = "Hogjects";
     repo = "Lufus";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-3i0CnhGvLTXutz8CQoH5q4PwZ23lAwnUo8H5TRJx+KE=";
+    hash = "sha256-3i0CnhGvLTXutz8CQoH5q4PwZ23lAwnUo8H5TRJx+KE=";
   };
 
   propagatedBuildInputs = with python313Packages; [
@@ -45,8 +45,6 @@ python313Packages.buildPythonApplication (finalAttrs: {
       --prefix PYTHONPATH : "$out/${python313Packages.python.sitePackages}:${python313Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
 
     install -Dm644 src/lufus/gui/assets/lufus.png -t $out/share/icons/hicolor/64x64/apps
-
-    copyDesktopItems
   '';
 
   desktopItems = [
@@ -64,7 +62,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
   ];
 
   meta = {
-    description = "A rufus clone written in py and designed to work with linux";
+    description = "Rufus clone written in py and designed to work with linux";
     homepage = "https://github.com/Hogjects/Lufus";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Simon-Weij ];
