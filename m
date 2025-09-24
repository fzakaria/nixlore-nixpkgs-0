From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yapsy: 1.12.2-unstable-2023-03-29 -> 1.12.2-unstable-2023-03-28
Date: Wed, 24 Sep 2025 00:37:35 +0000
Message-ID: <445673.patch.6010a7a6a92d@nixpkgs.nixlore.dev>
In-Reply-To: <445673@nixpkgs.nixlore.dev>
References: <445673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445673/commits/6010a7a6a92dbd15004b4c39ffad869f4295d2ee
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the same version as before, it just uses the committer's time zone for
consistency with the scripts.

Speaking of scripts, I set passthru.updateScript.
This should stop spurious r-ryantm PRs.

Closes: #436561
---
 pkgs/development/python-modules/yapsy/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index 256d421f918f..ba3818351bab 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -4,11 +4,12 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  unstableGitUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "yapsy";
-  version = "1.12.2-unstable-2023-03-29";
+  version = "1.12.2-unstable-2023-03-28";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -26,6 +27,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "yapsy" ];
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "release_Yapsy-";
+  };
+
   meta = with lib; {
     homepage = "https://yapsy.sourceforge.net/";
     description = "Yet another plugin system";
