From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ghome-foyer-api: 1.2.3 -> 3.1.0
Date: Sun, 29 Nov 2026 07:44:16 +0000
Message-ID: <594932.patch.542a807b20a2@nixpkgs.nixlore.dev>
In-Reply-To: <594932@nixpkgs.nixlore.dev>
References: <594932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594932/commits/542a807b20a2c3cae04d0322a348044028cd3615
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghome-foyer-api/default.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
index 8f33c29ef461..784000da8ad7 100644
--- a/pkgs/development/python-modules/ghome-foyer-api/default.nix
+++ b/pkgs/development/python-modules/ghome-foyer-api/default.nix
@@ -8,16 +8,16 @@
   protobuf,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ghome-foyer-api";
-  version = "1.2.3";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KapJI";
     repo = "ghome-foyer-api";
-    tag = "v${version}";
-    hash = "sha256-hIprnkfAUbKoAp++sxu+T7MuGqLKOM1N1hqGBDOSo3k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wI1Df4t11g18jzUFzSkJvhrbW54BfXN1jvzvI7YSncg=";
   };
 
   buildInputs = [
@@ -37,10 +37,10 @@ buildPythonPackage rec {
   meta = {
     description = "Generated Python protobuf stubs for Google Home internal API";
     homepage = "https://github.com/KapJI/ghome-foyer-api";
-    changelog = "https://github.com/KapJI/ghome-foyer-api/releases/tag/${src.tag}";
+    changelog = "https://github.com/KapJI/ghome-foyer-api/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hensoko
     ];
   };
-}
+})
