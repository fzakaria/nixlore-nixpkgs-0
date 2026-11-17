From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.x-wr-timezone: use finalAttrs; add mainProgram
Date: Tue, 17 Nov 2026 14:51:19 +0000
Message-ID: <589544.patch.865ca9fae1fe@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/865ca9fae1fea44cad06053d3d47b693d1a7cc6d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/x-wr-timezone/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index 030f6f37a305..a29bf1559d4f 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -13,7 +13,7 @@
   pytest-click,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "x-wr-timezone";
   version = "2.0.1";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "x-wr-timezone";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Llpe3Z0Yfd0vRgx95D4YVrnNJk0g/VqPuNvtUrUpFk0=";
   };
 
@@ -48,11 +48,12 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "x_wr_timezone" ];
 
   meta = {
-    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${src.tag}/README.rst#changelog";
+    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${finalAttrs.src.tag}/README.rst#changelog";
     description = "Convert calendars using X-WR-TIMEZONE to standard ones";
     homepage = "https://github.com/PyCalendar/x-wr-timezone";
     license = lib.licenses.lgpl3Plus;
+    mainProgram = "x-wr-timezone";
     maintainers = with lib.maintainers; [ dotlambda ];
     teams = with lib.teams; [ ngi ];
   };
-}
+})
