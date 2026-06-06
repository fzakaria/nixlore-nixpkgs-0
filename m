From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.basemap-data: migrate to pyproject
Date: Sat, 06 Jun 2026 08:08:48 +0000
Message-ID: <528700.patch.7fd0274834c8@nixpkgs.nixlore.dev>
In-Reply-To: <528700@nixpkgs.nixlore.dev>
References: <528700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528700/commits/7fd0274834c8b2c0c4204bc3686e1e41d97ac902
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/basemap-data/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/basemap-data/default.nix b/pkgs/development/python-modules/basemap-data/default.nix
index 5c8a754d8241..2a736ab2c2d9 100644
--- a/pkgs/development/python-modules/basemap-data/default.nix
+++ b/pkgs/development/python-modules/basemap-data/default.nix
@@ -1,14 +1,17 @@
 {
   lib,
   buildPythonPackage,
+  setuptools,
   basemap,
 }:
 
 buildPythonPackage rec {
   pname = "basemap-data";
-  format = "setuptools";
+  pyproject = true;
   inherit (basemap) version src;
 
+  build-system = [ setuptools ];
+
   sourceRoot = "${src.name}/data/basemap_data";
 
   # no tests
