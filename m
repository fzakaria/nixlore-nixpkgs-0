From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.w3lib: 2.4.1 -> 2.5.0
Date: Wed, 04 Nov 2026 23:33:12 +0000
Message-ID: <583382.patch.ae5f7ae53a31@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382/commits/ae5f7ae53a31cf5cb5a4d2a2f21180ca653b6d83
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scrapy/w3lib/compare/v2.4.1...v2.5.0

Changelog: https://github.com/scrapy/w3lib/blob/v2.5.0/NEWS
---
 pkgs/development/python-modules/w3lib/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
index f386a43ef40b..40e66962902d 100644
--- a/pkgs/development/python-modules/w3lib/default.nix
+++ b/pkgs/development/python-modules/w3lib/default.nix
@@ -3,24 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  hypothesis,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "w3lib";
-  version = "2.4.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scrapy";
     repo = "w3lib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RcjsuzlHx3vp0tBucCQZQTVq9FsxSpY9iLwlvoo02cE=";
+    hash = "sha256-FaH3NrQ1qAH3tJbIiAVeJXxiTjF7861kl3U5Ux3HrlU=";
   };
 
   build-system = [ hatchling ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "w3lib" ];
 
