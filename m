From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 18 Nov 2025 05:04:04 +0000
Message-ID: <462778.patch.0fbd8505b045@nixpkgs.nixlore.dev>
In-Reply-To: <462778@nixpkgs.nixlore.dev>
References: <462778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462778/commits/0fbd8505b045cfe9d5ade255cf516b401fad621b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ekey-bionyxpy/default.nix | 5 +----
 pkgs/servers/home-assistant/component-packages.nix        | 4 +++-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ekey-bionyxpy/default.nix b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
index 48121fe29099..322d87b4b185 100644
--- a/pkgs/development/python-modules/ekey-bionyxpy/default.nix
+++ b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "richardpolzer";
     repo = "ekey-bionyx-api";
@@ -41,6 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/richardpolzer/ekey-bionyx-api";
     changelog = "https://github.com/richardpolzer/ekey-bionyx-api/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jamiemagee ];
   };
 }
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 8869697e9cde..b071fff87c55 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1457,7 +1457,8 @@
       ];
     "ekeybionyx" =
       ps: with ps; [
-      ]; # missing inputs: ekey-bionyxpy
+        ekey-bionyxpy
+      ];
     "electrasmart" =
       ps: with ps; [
         pyelectra
@@ -7241,6 +7242,7 @@
     "efergy"
     "eheimdigital"
     "eight_sleep"
+    "ekeybionyx"
     "electrasmart"
     "electric_kiwi"
     "elevenlabs"
