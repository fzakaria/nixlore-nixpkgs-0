From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuclear: add upstream patch to fix py314 support
Date: Thu, 07 May 2026 03:24:30 +0000
Message-ID: <517519.patch.d86a6da17289@nixpkgs.nixlore.dev>
In-Reply-To: <517519@nixpkgs.nixlore.dev>
References: <517519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517519/commits/d86a6da17289e3c771449f6ac8e3bf4b31b7e193
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuclear/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nuclear/default.nix b/pkgs/development/python-modules/nuclear/default.nix
index 970a59bd7e80..22a08fdd2974 100644
--- a/pkgs/development/python-modules/nuclear/default.nix
+++ b/pkgs/development/python-modules/nuclear/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pytestCheckHook,
   colorama,
   mock,
@@ -23,6 +24,13 @@ buildPythonPackage rec {
     hash = "sha256-hoOvISKjl5XTxtv8I3BSkOI7oZFSL+yA3NiYceJGcIY=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/igrek51/nuclear/commit/e6930046d1312f92e231ec8e2b435bc184a75823.patch";
+      hash = "sha256-roE4ZGK1TeVupJL9KQYZtY+lZtRgJ03AQNKrT1F5ajc=";
+    })
+  ];
+
   build-system = [ setuptools ];
   dependencies = [
     colorama
