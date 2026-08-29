From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] eartag: modernize
Date: Sat, 29 Aug 2026 16:22:08 +0000
Message-ID: <557740.patch.048702093e25@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/048702093e25837f5be7cbefa12c4d0061cfb614
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License has been updated to proper MIT with
https://gitlab.gnome.org/World/eartag/-/commit/c13ac6d1c141655d862a1c9e8960cdb3972e0c50.
---
 pkgs/by-name/ea/eartag/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
index e065c264543d..08a45160dd8a 100644
--- a/pkgs/by-name/ea/eartag/package.nix
+++ b/pkgs/by-name/ea/eartag/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "eartag";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-Iwfk0SqxYF2bzkKZNqGonJh8MQ2c+K1wN0o4GECR/Rw=";
   };
 
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libadwaita
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     aiofiles
     aiohttp
     pygobject3
@@ -86,12 +86,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://gitlab.gnome.org/World/eartag";
     description = "Simple music tag editor";
     changelog = "https://gitlab.gnome.org/World/eartag/-/releases/${finalAttrs.version}";
-    # This seems to be using ICU license but we're flagging it to MIT license
-    # since ICU license is a modified version of MIT and to prevent it from
-    # being incorrectly identified as unfree software.
     license = lib.licenses.mit;
     mainProgram = "eartag";
-    maintainers = [ ];
     teams = [ lib.teams.gnome-circle ];
   };
 })
