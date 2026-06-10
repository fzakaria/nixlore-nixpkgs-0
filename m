From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.colorful: Ignore development versions for automatic updates
Date: Wed, 10 Jun 2026 15:46:40 +0000
Message-ID: <530410.patch.ee1a477d416b@nixpkgs.nixlore.dev>
In-Reply-To: <530410@nixpkgs.nixlore.dev>
References: <530410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530410/commits/ee1a477d416b5e16ce71a871aca21367015ab6d4
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorful/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
index cf890a3b95b4..d8be8caeab4b 100644
--- a/pkgs/development/python-modules/colorful/default.nix
+++ b/pkgs/development/python-modules/colorful/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   pytestCheckHook,
 }:
 
@@ -21,6 +22,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "colorful" ];
 
+  passthru.updateScript = gitUpdater {
+    # Drop the "v" tag prefix before version comparison.
+    rev-prefix = "v";
+    # Skip PEP 440 pre-release tags.
+    ignoredVersions = "(a|b|rc)[0-9]+$";
+  };
+
   meta = {
     description = "Library for terminal string styling";
     homepage = "https://github.com/timofurrer/colorful";
