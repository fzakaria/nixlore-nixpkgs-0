From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certifi: 2026.01.04 -> 2026.04.22
Date: Fri, 15 May 2026 09:46:27 +0000
Message-ID: <520379.patch.bf5fdca80e1c@nixpkgs.nixlore.dev>
In-Reply-To: <520379@nixpkgs.nixlore.dev>
References: <520379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520379/commits/bf5fdca80e1ce4799564b0e33adfd8a3f0a6382b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certifi/python-certifi/compare/2026.01.04...2026.04.22
---
 .../python-modules/certifi/default.nix            | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index 94ef983a6a8e..b796a18e32c7 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -1,22 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  cacert,
   fetchFromGitHub,
   setuptools,
+  cacert,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "certifi";
-  version = "2026.01.04";
+  version = "2026.04.22";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "certifi";
     repo = "python-certifi";
-    rev = version;
-    hash = "sha256-JXv12im46xKabIRVZ4FMSZUbpw2k8WCcaZZLX2pFteY=";
+    rev = finalAttrs.version;
+    hash = "sha256-bGeOrYd7ZUG0VIbgRiYIBK3JDRC5wpST5IrFHyWO/cg=";
   };
 
   patches = [
@@ -24,8 +25,8 @@ buildPythonPackage rec {
     ./env.patch
   ];
 
+  # Use our system-wide ca-bundle instead of the bundled one
   postPatch = ''
-    # Use our system-wide ca-bundle instead of the bundled one
     rm -v "certifi/cacert.pem"
     ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "certifi/cacert.pem"
   '';
@@ -47,4 +48,4 @@ buildPythonPackage rec {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ koral ];
   };
-}
+})
