From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colorful: Ignore development versions for automatic updates
Date: Thu, 04 Jun 2026 13:48:20 +0000
Message-ID: <527979.patch.d1086a097423@nixpkgs.nixlore.dev>
In-Reply-To: <527979@nixpkgs.nixlore.dev>
References: <527979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527979/commits/d1086a0974236a028eae8f50bc463242b77822fa
X-GitHub-Login: fliiiix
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
