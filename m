From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-ipmi: modernize
Date: Wed, 14 Oct 2026 05:50:04 +0000
Message-ID: <573901.patch.5927b805e11e@nixpkgs.nixlore.dev>
In-Reply-To: <573901@nixpkgs.nixlore.dev>
References: <573901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573901/commits/5927b805e11e2209963072195f822e1524afb69a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ipmi/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 85e30a851798..10ccdba972af 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-ipmi";
   version = "0.6.1";
   pyproject = true;
@@ -14,13 +14,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kontron";
     repo = "python-ipmi";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-yCMT0HRpRFoC8yv5f/VKtbRdf0JuwqJRbraLPaniTek=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "version=version," "version='${version}',"
+      --replace-fail "version=version," "version='${finalAttrs.version}',"
   '';
 
   build-system = [ setuptools ];
@@ -32,8 +32,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python IPMI Library";
     homepage = "https://github.com/kontron/python-ipmi";
+    changelog = "https://github.com/kontron/python-ipmi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "ipmitool.py";
   };
-}
+})
