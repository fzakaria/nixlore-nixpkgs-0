From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libparse-python: refactor and add updateScript
Date: Wed, 11 Feb 2026 20:15:00 +0000
Message-ID: <489522.patch.e8a70786533d@nixpkgs.nixlore.dev>
In-Reply-To: <489522@nixpkgs.nixlore.dev>
References: <489522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489522/commits/e8a70786533d11d1fb26c3b52a3227307e7c6b6a
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Refactor to use finalAttrs for better maintainability.
- Use unstableGitUpdater for automated updates.
---
 .../development/python-modules/libparse-python/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
index 3df9e3c1f480..e2d972e1edb7 100644
--- a/pkgs/development/python-modules/libparse-python/package.nix
+++ b/pkgs/development/python-modules/libparse-python/package.nix
@@ -5,9 +5,10 @@
   pytestCheckHook,
   setuptools,
   pybind11,
+  unstableGitUpdater,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "libparse-python";
   version = "0-unstable-2025-08-30";
   pyproject = true;
@@ -38,6 +39,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "libparse" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Python library for parsing Yosys output";
     homepage = "https://github.com/librelane/libparse-python";
@@ -45,4 +48,4 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [ gonsolo ];
     platforms = lib.platforms.linux;
   };
-}
+})
