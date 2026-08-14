From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scienceplots: 2.1.1 -> 2.2.2
Date: Fri, 14 Aug 2026 19:41:19 +0000
Message-ID: <552741.patch.a1b9c3cbdd0b@nixpkgs.nixlore.dev>
In-Reply-To: <552741@nixpkgs.nixlore.dev>
References: <552741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552741/commits/a1b9c3cbdd0b06dfab21c0aa1212077b9e9a848d
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scienceplots/default.nix      | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scienceplots/default.nix b/pkgs/development/python-modules/scienceplots/default.nix
index 3a4e3656277e..c647f6184067 100644
--- a/pkgs/development/python-modules/scienceplots/default.nix
+++ b/pkgs/development/python-modules/scienceplots/default.nix
@@ -1,22 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  setuptools,
+  fetchFromGitHub,
+  setuptools-scm,
   matplotlib,
 }:
 
 buildPythonPackage rec {
   pname = "SciencePlots";
-  version = "2.1.1";
+  version = "2.2.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2NGX40EPh+va0LnCZeqrWWCU+wgtlxI+g19rwygAq1Q=";
+  src = fetchFromGitHub {
+    owner = "garrettj403";
+    repo = "SciencePlots";
+    rev = version;
+    sha256 = "sha256-Sj0SdTu0M0wgTiUuC9ad73W8olsnbjzJgkaIsYKPYvo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools-scm ];
 
   dependencies = [ matplotlib ];
 
