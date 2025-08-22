From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.omemo: 1.2.0 -> 2.0.0
Date: Fri, 22 Aug 2025 12:13:58 +0000
Message-ID: <435865.patch.9aa687472ec9@nixpkgs.nixlore.dev>
In-Reply-To: <435865@nixpkgs.nixlore.dev>
References: <435865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435865/commits/9aa687472ec943f0725d1283d68a3fd67f122ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omemo/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
index 6da744b55618..8f4fa6a957df 100644
--- a/pkgs/development/python-modules/omemo/default.nix
+++ b/pkgs/development/python-modules/omemo/default.nix
@@ -10,20 +10,23 @@
 
   pytestCheckHook,
   oldmemo,
+  twomemo,
+  pytest-asyncio,
+  pytest-cov-stub,
 
   # passthru
   omemo,
 }:
 buildPythonPackage rec {
   pname = "omemo";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "python-omemo";
     tag = "v${version}";
-    hash = "sha256-egb4UFoF/gS3LKutArnJSXxDYH/xyBLOxWec98rOT9Y=";
+    hash = "sha256-uA8Nv8xT6ROlE9eM/Oz2j5HsYtvWzKEu7DSd/ws+WZY=";
   };
 
   build-system = [
@@ -40,6 +43,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     oldmemo
+    twomemo
+    pytest-asyncio
+    pytest-cov-stub
   ]
   ++ oldmemo.optional-dependencies.xml;
 
