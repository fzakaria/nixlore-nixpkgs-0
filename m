From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataset: modernize
Date: Wed, 13 Aug 2025 20:04:56 +0000
Message-ID: <433476.patch.85bde34d9b6e@nixpkgs.nixlore.dev>
In-Reply-To: <433476@nixpkgs.nixlore.dev>
References: <433476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433476/commits/85bde34d9b6e711c8ce14fc728f7263b0bf817ff
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataset/default.nix        | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
index 88ba3b024da0..d02b4ff9e980 100644
--- a/pkgs/development/python-modules/dataset/default.nix
+++ b/pkgs/development/python-modules/dataset/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
+  setuptools,
   alembic,
   banal,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   sqlalchemy_1_4,
 }:
@@ -11,16 +12,22 @@
 buildPythonPackage rec {
   pname = "dataset";
   version = "1.6.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-d9NiEY9nqMu0hI29MKs2K5+nz+vb+vQmycUAyziWmpk=";
+  src = fetchFromGitHub {
+    owner = "pudo";
+    repo = "dataset";
+    tag = version;
+    hash = "sha256-hu1Qa5r3eT+xHFrCuYyJ9ZWvyoJBsisO34zvkch65Tc=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     (alembic.override { sqlalchemy = sqlalchemy_1_4; })
     banal
     # SQLAlchemy >= 2.0.0 is unsupported
