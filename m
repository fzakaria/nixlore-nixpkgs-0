From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.executor: fix for python 3.13+
Date: Thu, 04 Jun 2026 19:10:01 +0000
Message-ID: <528079.patch.a3783c598977@nixpkgs.nixlore.dev>
In-Reply-To: <528079@nixpkgs.nixlore.dev>
References: <528079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528079/commits/a3783c59897789dd491dbbd5c5329aac1ba28b5a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/executor/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
index dd057870b7c1..a240e3db8b7b 100644
--- a/pkgs/development/python-modules/executor/default.nix
+++ b/pkgs/development/python-modules/executor/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
-  pythonAtLeast,
   coloredlogs,
   humanfriendly,
   property-manager,
@@ -19,9 +19,6 @@ buildPythonPackage (finalAttrs: {
   version = "23.2";
   pyproject = true;
 
-  # pipes is removed in python 3.13
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "xolox";
     repo = "python-executor";
@@ -29,6 +26,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Gjv+sUtnP11cM8GMGkFzXHVx0c2XXSU56L/QwoQxINc=";
   };
 
+  patches = [
+    # https://github.com/xolox/python-executor/pull/26
+    (fetchpatch2 {
+      name = "python313-compat.patch";
+      url = "https://github.com/xolox/python-executor/commit/4c5f4b44543bfb48ad790c440d1d7d0933e12499.patch?full_index=1";
+      hash = "sha256-pfWdLaREikzBaey75Tb+GiE+pUCl1h2OmsjlpzKOlno=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
