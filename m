From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.unearth: unbreak with patch from upstream
Date: Wed, 19 Aug 2026 00:02:34 +0000
Message-ID: <554120.patch.dc8f66a2ba04@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/dc8f66a2ba0472f73667e00b5091dc17ba0e4444
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/329669767

(cherry picked from commit 605519e2ea16977ed2d1799596d74d2cfb788fe5)
---
 pkgs/development/python-modules/unearth/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
index 8ff4f4590a36..a2f6ab05c389 100644
--- a/pkgs/development/python-modules/unearth/default.nix
+++ b/pkgs/development/python-modules/unearth/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   packaging,
   pdm-backend,
   httpx,
@@ -23,6 +24,16 @@ buildPythonPackage rec {
     hash = "sha256-HlPX9S9G3V+HXnf/HFWxJHfiFaCS5LZsl2SnffSptSA=";
   };
 
+  patches = [
+    # https://github.com/frostming/unearth/pull/176
+    (fetchpatch {
+      name = "fix-packaging-26.0-changes.patch";
+      url = "https://github.com/frostming/unearth/commit/69ece0800edeefb1daf035bb0ee348e17a4393fd.patch";
+      hash = "sha256-t/Ubv9qC1Fvh4JsnfVgOZO/O7ZpCGHugBUt9qAjnH8c=";
+      excludes = [ "pdm.lock" ];
+    })
+  ];
+
   build-system = [ pdm-backend ];
 
   dependencies = [
