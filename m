From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.zeroc-ice: mark as broken
Date: Mon, 17 Nov 2025 05:05:00 +0000
Message-ID: <462470.patch.67b2a831d0f5@nixpkgs.nixlore.dev>
In-Reply-To: <462470@nixpkgs.nixlore.dev>
References: <462470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462470/commits/67b2a831d0f5e2d11a61707311a5b424d81e723a
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zeroc-ice/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/zeroc-ice/default.nix b/pkgs/development/python-modules/zeroc-ice/default.nix
index bab5db2297c5..d6bb679931f8 100644
--- a/pkgs/development/python-modules/zeroc-ice/default.nix
+++ b/pkgs/development/python-modules/zeroc-ice/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchPypi,
   setuptools,
   bzip2,
@@ -12,6 +13,11 @@ buildPythonPackage rec {
   version = "3.7.10.1";
   pyproject = true;
 
+  # Upstream PR: https://github.com/zeroc-ice/ice/pull/2910
+  # But this hasn't been merged into the 3.7 branch, and the patch doesn't
+  # apply cleanly.
+  disabled = pythonAtLeast "3.13";
+
   src = fetchPypi {
     pname = "zeroc_ice";
     inherit version;
