From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-download: switch to pyproject
Date: Thu, 02 Jul 2026 07:27:38 +0000
Message-ID: <537710.patch.c0ea83af87d9@nixpkgs.nixlore.dev>
In-Reply-To: <537710@nixpkgs.nixlore.dev>
References: <537710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537710/commits/c0ea83af87d9eed72c0df4608c90054e14520d25
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-download/default.nix             | 30 ++++++++-----------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/requests-download/default.nix b/pkgs/development/python-modules/requests-download/default.nix
index e6f52acfd6ab..96588163dc24 100644
--- a/pkgs/development/python-modules/requests-download/default.nix
+++ b/pkgs/development/python-modules/requests-download/default.nix
@@ -1,33 +1,29 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  flit,
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requests-download";
   version = "0.1.2";
+  pyproject = true;
 
-  format = "wheel";
-
-  #src = pkgs.fetchurl {
-  #  url = "https://files.pythonhosted.org/packages/60/af/10f899f0574a81cbc511124c08d7c7dc46c20d4f956a6a3c793ad4330bb4/requests_download-0.1.2-py2.py3-none-any.whl";
-  #  sha256 = "1ballx1hljpdpyvqzqn79m0dc21z2smrnxk2ylb6dbpg5crrskcr";
-  #};
-
-  src = fetchPypi {
-    pname = "requests_download";
-    inherit version;
-    format = "wheel";
-    sha256 = "1ballx1hljpdpyvqzqn79m0dc21z2smrnxk2ylb6dbpg5crrskcr";
+  src = fetchFromGitHub {
+    owner = "takluyver";
+    repo = "requests_download";
+    tag = finalAttrs.version;
+    hash = "sha256-KLbROCvXNhvnoZHX5aGrXUI38oQuCM88ctIM/02Nmsc=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ flit ];
+  dependencies = [ requests ];
 
   meta = {
     description = "Download files using requests and save them to a target path";
-    homepage = "https://www.github.com/takluyver/requests_download";
+    homepage = "https://github.com/takluyver/requests_download";
     license = lib.licenses.mit;
   };
-}
+})
