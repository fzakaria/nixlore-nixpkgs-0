From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iocsearcher: migrate to finalAttrs
Date: Tue, 19 May 2026 20:51:34 +0000
Message-ID: <522060.patch.ac80d8a04d6a@nixpkgs.nixlore.dev>
In-Reply-To: <522060@nixpkgs.nixlore.dev>
References: <522060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522060/commits/ac80d8a04d6a3ebe5ad9af15de15e8c4a01ad832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iocsearcher/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index 8920637b2677..50f55bb9f668 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -20,7 +20,7 @@
   solders,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "iocsearcher";
   version = "2.8.3";
   pyproject = true;
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "malicialab";
     repo = "iocsearcher";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-jNITY4X6ywlkjzS5Udpd46JG7PoycXyy0uJ7+UqjuF4=";
   };
 
@@ -61,9 +61,9 @@ buildPythonPackage rec {
   meta = {
     description = "Library and command line tool for extracting indicators of compromise (IOCs)";
     homepage = "https://github.com/malicialab/iocsearcher";
-    changelog = "https://github.com/malicialab/iocsearcher/releases/tag/v${version}";
+    changelog = "https://github.com/malicialab/iocsearcher/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "iocsearcher";
   };
-}
+})
