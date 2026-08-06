From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tabview: migrate to pyproject
Date: Thu, 06 Aug 2026 21:47:43 +0000
Message-ID: <550004.patch.b8f705e7d20d@nixpkgs.nixlore.dev>
In-Reply-To: <550004@nixpkgs.nixlore.dev>
References: <550004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550004/commits/b8f705e7d20d9f1a8e02ecef22b811d7d266e788
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabview/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tabview/default.nix b/pkgs/development/python-modules/tabview/default.nix
index 94fc809c9bda..a1a1ffddd957 100644
--- a/pkgs/development/python-modules/tabview/default.nix
+++ b/pkgs/development/python-modules/tabview/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   unittestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "tabview";
   version = "1.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   # newest release only available as wheel on pypi
   src = fetchFromGitHub {
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     sha256 = "1d1l8fhdn3w2zg7wakvlmjmgjh9lh9h5fal1clgyiqmhfix4cn4m";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ unittestCheckHook ];
 
   meta = {
