From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.termcolor: 3.1.0 -> 3.3.0
Date: Sat, 14 Feb 2026 19:08:08 +0000
Message-ID: <490477.patch.374511810eb6@nixpkgs.nixlore.dev>
In-Reply-To: <490477@nixpkgs.nixlore.dev>
References: <490477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490477/commits/374511810eb62a3d888ca9583a7a789920bf2d1e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/termcolor/termcolor/releases/tag/3.3.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/termcolor/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/termcolor/default.nix b/pkgs/development/python-modules/termcolor/default.nix
index 04204e79d1c5..88501683de8d 100644
--- a/pkgs/development/python-modules/termcolor/default.nix
+++ b/pkgs/development/python-modules/termcolor/default.nix
@@ -9,14 +9,19 @@
 
 buildPythonPackage rec {
   pname = "termcolor";
-  version = "3.1.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-am3X++5YGQnu7Gp1bP8df3w3YGOxTkopjcSYAwnlWXA=";
+    hash = "sha256-NIhxymSOxqmpg6E6tibArM4C9RW54ZgzMrF695eVIcU=";
   };
 
+  postPatch = ''
+    # Unknown classifier, likely only once 3.15 is released
+    sed -i "/Programming Language :: Python :: 3.15/d" pyproject.toml
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
