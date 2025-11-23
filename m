From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.python-kasa: modernize
Date: Sun, 23 Nov 2025 11:13:50 +0000
Message-ID: <464231.patch.cd7714eeee2a@nixpkgs.nixlore.dev>
In-Reply-To: <464231@nixpkgs.nixlore.dev>
References: <464231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464231/commits/cd7714eeee2a9f10addb0a00699418b807295e8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-kasa/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index fb674db40302..cef5a75eb943 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -16,7 +16,6 @@
   pytest-socket,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
   rich,
   voluptuous,
 }:
@@ -26,8 +25,6 @@ buildPythonPackage rec {
   version = "0.10.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "python-kasa";
     repo = "python-kasa";
@@ -77,7 +74,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API for TP-Link Kasa Smarthome products";
     homepage = "https://python-kasa.readthedocs.io/";
-    changelog = "https://github.com/python-kasa/python-kasa/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/python-kasa/python-kasa/blob/${src.tag}/CHANGELOG.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fab ];
     mainProgram = "kasa";
