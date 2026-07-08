From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.pyleri: migrate to finalAttrs
Date: Wed, 08 Jul 2026 19:39:37 +0000
Message-ID: <539698.patch.f6d4e77bcc4c@nixpkgs.nixlore.dev>
In-Reply-To: <539698@nixpkgs.nixlore.dev>
References: <539698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539698/commits/f6d4e77bcc4c20e9c0ab3cc6c857e8353fd5ee7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyleri/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyleri/default.nix b/pkgs/development/python-modules/pyleri/default.nix
index 8812015925bd..de4e474b6699 100644
--- a/pkgs/development/python-modules/pyleri/default.nix
+++ b/pkgs/development/python-modules/pyleri/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyleri";
   version = "1.5.1";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "pyleri";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-EmdQdUKFkt3sERU0Q4JOdoiFIvtRIRIl4V4BTId7Ngo=";
   };
 
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to parse SiriDB";
     homepage = "https://github.com/cesbit/pyleri";
-    changelog = "https://github.com/cesbit/pyleri/releases/tag/${src.tag}";
+    changelog = "https://github.com/cesbit/pyleri/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
