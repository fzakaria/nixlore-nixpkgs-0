From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynx584: 0.8.2 -> 0.9.0
Date: Sat, 24 Oct 2026 19:39:17 +0000
Message-ID: <578464.patch.ec970f5921ae@nixpkgs.nixlore.dev>
In-Reply-To: <578464@nixpkgs.nixlore.dev>
References: <578464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578464/commits/ec970f5921aec0924bd388f3e57769615f0747a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kk7ds/pynx584/compare/0.8.2...0.9.0

Changelog: https://github.com/kk7ds/pynx584/releases/tag/0.9.0
---
 pkgs/development/python-modules/pynx584/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pynx584/default.nix b/pkgs/development/python-modules/pynx584/default.nix
index be8a7f240a77..10d671670ff7 100644
--- a/pkgs/development/python-modules/pynx584/default.nix
+++ b/pkgs/development/python-modules/pynx584/default.nix
@@ -12,16 +12,16 @@
   stevedore,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pynx584";
-  version = "0.8.2";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "pynx584";
-    tag = "0.8.2";
-    hash = "sha256-q5ra7tH4kaBrw0VAiyMsmWOkVhA7Y6bRuFP8dlxQjsE=";
+    tag = finalAttrs.version;
+    hash = "sha256-hTBi/muMmPrn7AVHQuuM3egADW+p18eFzU7l6bN/NkM=";
   };
 
   build-system = [ setuptools ];
@@ -44,7 +44,8 @@ buildPythonPackage {
   meta = {
     description = "Python package for communicating to NX584/NX8E interfaces";
     homepage = "https://github.com/kk7ds/pynx584";
+    changelog = "https://github.com/kk7ds/pynx584/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
