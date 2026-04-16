From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow: apply patch for CVE-2026-40192
Date: Thu, 16 Apr 2026 08:13:03 +0000
Message-ID: <510523.patch.267afd619efc@nixpkgs.nixlore.dev>
In-Reply-To: <510523@nixpkgs.nixlore.dev>
References: <510523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510523/commits/267afd619efc138ac230b285ae924faec4b9bb43
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-pillow/Pillow/security/advisories/GHSA-whj4-6x5x-4v2j

Fixes https://github.com/NixOS/nixpkgs/issues/510505

Not-cherry-picked-because: 12.2.0 release notes mentions API changes and the patch applies cleanly
---
 pkgs/development/python-modules/pillow/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index bc4007bd63c9..94debf52dc9d 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -54,6 +55,15 @@ buildPythonPackage rec {
     hash = "sha256-NlmNabyoHiakwvomjivTA7N304ovNCMDSaBLSmcmZ7w=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/python-pillow/Pillow/security/advisories/GHSA-whj4-6x5x-4v2j
+      name = "CVE-2026-40192.patch";
+      url = "https://github.com/python-pillow/Pillow/commit/3cb854e8b2bab43f40e342e665f9340d861aa628.patch";
+      hash = "sha256-7Hh72WoD7Iy/aB1J7w5X6ge3wx4lPWAQrOR6luO0FOg=";
+    })
+  ];
+
   build-system = [
     setuptools
     pybind11
