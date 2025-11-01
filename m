From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.txtai: apply patch for CVE-2025-10854
Date: Sat, 01 Nov 2025 16:15:43 +0000
Message-ID: <457572.patch.b238ce47a856@nixpkgs.nixlore.dev>
In-Reply-To: <457572@nixpkgs.nixlore.dev>
References: <457572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457572/commits/b238ce47a856420d1f74c724906d6386ef333891
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #457571

Not-cherry-picked-because: unsure if the bump 9.0.1 from 8.2.0 would
introduce breaking changes or not and the patch applies cleanly.
---
 pkgs/development/python-modules/txtai/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 0dcf286f9915..31e18328f39c 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -230,6 +231,14 @@ buildPythonPackage {
   inherit version src;
   pyproject = true;
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2025-10854.patch";
+      url = "https://github.com/neuml/txtai/commit/303a2576155d3adffdc52b939b2bb05125ca479a.patch";
+      hash = "sha256-O1ra8esOAYQk5YT1Sr5qhxgF5YB0tBIRKxAZ9MgjQxI=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   pythonRemoveDeps = [
