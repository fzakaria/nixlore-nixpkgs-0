From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.textfsm: 1.1.3 -> 2.1.0
Date: Tue, 22 Jul 2025 07:56:17 +0000
Message-ID: <427379.patch.b06a842bef56@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379/commits/b06a842bef5605e1e5c83421a2fa33f94a5d355a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/textfsm/compare/refs/tags/v1.1.3...refs/tags/v2.1.0
(cherry picked from commit c4469f9b92813d267fe10556537741313f44fe02)
---
 .../python-modules/textfsm/default.nix        | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/textfsm/default.nix b/pkgs/development/python-modules/textfsm/default.nix
index 89ba02bf4f25..397b1cb2ce27 100644
--- a/pkgs/development/python-modules/textfsm/default.nix
+++ b/pkgs/development/python-modules/textfsm/default.nix
@@ -2,33 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  six,
-  future,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "textfsm";
-  version = "1.1.3";
-  format = "setuptools";
+  version = "2.1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-IHgKG8v0X+LSK6purWBdwDnI/BCs5XA12ZJixuqqXWg=";
+    tag = "v${version}";
+    hash = "sha256-ygVcDdT85mRN+qYfTZqraRVyp2JlLwwujBW1e/pPJNc=";
   };
 
-  # upstream forgot to update the release version
-  postPatch = ''
-    substituteInPlace textfsm/__init__.py \
-      --replace "1.1.2" "1.1.3"
-  '';
-
-  propagatedBuildInputs = [
-    six
-    future
-  ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
