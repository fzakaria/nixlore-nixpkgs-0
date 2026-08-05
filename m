From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hakuin: add pyprojectVersionPatchHook
Date: Wed, 05 Aug 2026 21:17:06 +0000
Message-ID: <549672.patch.2e6bbe27fb32@nixpkgs.nixlore.dev>
In-Reply-To: <549672@nixpkgs.nixlore.dev>
References: <549672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549672/commits/2e6bbe27fb32678637b98291f6e5b29d981264f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hakuin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/hakuin/default.nix b/pkgs/development/python-modules/hakuin/default.nix
index ffe2bd5358d8..9d1469a9c2ba 100644
--- a/pkgs/development/python-modules/hakuin/default.nix
+++ b/pkgs/development/python-modules/hakuin/default.nix
@@ -6,6 +6,7 @@
   hatchling,
   jinja2,
   nltk,
+  pyprojectVersionPatchHook,
   sqlglot,
 }:
 
@@ -23,6 +24,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     jinja2
@@ -40,5 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pruzko/hakuin";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "hk";
   };
 }
