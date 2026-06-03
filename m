From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/91] python3Packages.pythonkuma: migrate to finalAttrs
Date: Wed, 03 Jun 2026 02:53:19 +0000
Message-ID: <527384.patch.6c1fcce9ca54@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/6c1fcce9ca543d75167150354bcb5b65e272ea11
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonkuma/default.nix         | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pythonkuma/default.nix b/pkgs/development/python-modules/pythonkuma/default.nix
index b68e7d4f5f12..72d4bbc8b87c 100644
--- a/pkgs/development/python-modules/pythonkuma/default.nix
+++ b/pkgs/development/python-modules/pythonkuma/default.nix
@@ -7,20 +7,17 @@
   hatchling,
   mashumaro,
   prometheus-client,
-  pythonOlder,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pythonkuma";
   version = "0.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pythonkuma";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-jQapfwdDuHb5Ha25cUQycfRb/A07pRtm92Iy8bbYfqI=";
   };
 
@@ -38,15 +35,13 @@ buildPythonPackage rec {
   # Tests are minimal and don't test functionality
   doCheck = false;
 
-  pythonImportsCheck = [
-    "pythonkuma"
-  ];
+  pythonImportsCheck = [ "pythonkuma" ];
 
   meta = {
     description = "Simple Python wrapper for Uptime Kuma";
     homepage = "https://github.com/tr4nt0r/pythonkuma";
-    changelog = "https://github.com/tr4nt0r/pythonkuma/releases/tag/v${version}";
+    changelog = "https://github.com/tr4nt0r/pythonkuma/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
