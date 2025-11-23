From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asyncinotify: modernize
Date: Sun, 23 Nov 2025 14:38:11 +0000
Message-ID: <464287.patch.8a1266b33f3d@nixpkgs.nixlore.dev>
In-Reply-To: <464287@nixpkgs.nixlore.dev>
References: <464287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464287/commits/8a1266b33f3d76b0dbf920886a4b48f9520660e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncinotify/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/asyncinotify/default.nix b/pkgs/development/python-modules/asyncinotify/default.nix
index 40d2e98945f8..3c67324e45fc 100644
--- a/pkgs/development/python-modules/asyncinotify/default.nix
+++ b/pkgs/development/python-modules/asyncinotify/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flit-core,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "4.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "absperf";
     repo = "asyncinotify";
@@ -37,7 +34,7 @@ buildPythonPackage rec {
     ];
     description = "Module for inotify";
     homepage = "https://github.com/absperf/asyncinotify/";
-    changelog = "https://github.com/absperf/asyncinotify/releases/tag/v${version}";
+    changelog = "https://github.com/absperf/asyncinotify/releases/tag/${src.tag}";
     license = licenses.mpl20;
     maintainers = with maintainers; [ cynerd ];
   };
