From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.weblate-language-data: 2026.10 -> 2026.11
Date: Wed, 18 Nov 2026 14:43:36 +0000
Message-ID: <589941.patch.655f6196d18f@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/655f6196d18f5ebbfe35a19b18dbc290aad5434b
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/language-data/compare/2026.10...2026.11

Changelog: https://github.com/WeblateOrg/language-data/releases/tag/2026.11
---
 .../weblate-language-data/default.nix              | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-language-data/default.nix b/pkgs/development/python-modules/weblate-language-data/default.nix
index 724c41ff5a6d..4c799205c7d3 100644
--- a/pkgs/development/python-modules/weblate-language-data/default.nix
+++ b/pkgs/development/python-modules/weblate-language-data/default.nix
@@ -3,12 +3,12 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  translate-toolkit,
+  setuptools-gettext,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "weblate-language-data";
-  version = "2026.10";
+  version = "2026.11";
   pyproject = true;
 
   # nixpkgs-update: no auto update
@@ -17,12 +17,14 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "language-data";
     tag = finalAttrs.version;
-    hash = "sha256-/kfdgsOT+6RulyzJuUsXK2gpUebaqNN58N66EzshwS0=";
+    hash = "sha256-+ZCQbljkXp9NTtT+oYFuBpNxKfHXBzJUAhaqTot8430=";
   };
 
-  build-system = [ setuptools ];
-
-  dependencies = [ translate-toolkit ];
+  build-system = [
+    setuptools
+    setuptools-gettext
+  ]
+  ++ setuptools-gettext.optional-dependencies.translate-toolkit;
 
   # No tests
   doCheck = false;
