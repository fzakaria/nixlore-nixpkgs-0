From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.feedparser: 6.0.14 -> 6.0.14
Date: Wed, 07 Oct 2026 18:13:12 +0000
Message-ID: <571450.patch.d8c8fe963ca3@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/d8c8fe963ca3575248a65f0c187b9f258b7b2c16
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kurtmckee/feedparser/compare/v6.0.14...v6.0.14

Changelog: https://feedparser.readthedocs.io/en/latest/changelog
---
 .../python-modules/feedparser/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 1e461251d8ff..6081be499853 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
   buildPythonPackage,
+  feedparser-sgmllib,
   fetchFromGitHub,
   python,
+  requests,
   setuptools,
-  sgmllib3k,
 }:
 
 buildPythonPackage rec {
   pname = "feedparser";
-  version = "6.0.12";
+  version = "6.0.14";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -18,12 +19,15 @@ buildPythonPackage rec {
     owner = "kurtmckee";
     repo = "feedparser";
     tag = "v${version}";
-    hash = "sha256-ZLn4Naf0CQG04iXfVJVimrBQ7TGBEPcEPCF3XMjX/Mo=";
+    hash = "sha256-b2NnirUFJ1uAqIl4h/UoAff5am/D2pIuundZyzzQFfU=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ sgmllib3k ];
+  dependencies = [
+    feedparser-sgmllib
+    requests
+  ];
 
   checkPhase = ''
     runHook preCheck
