From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynuki: 1.6.3 -> 1.7.0
Date: Sat, 24 Oct 2026 19:26:00 +0000
Message-ID: <578453.patch.9f98cd24a960@nixpkgs.nixlore.dev>
In-Reply-To: <578453@nixpkgs.nixlore.dev>
References: <578453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578453/commits/9f98cd24a9608c93ed241f1673f88532b6fb9f92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pschmitt/pynuki/releases/tag/1.7.0
---
 .../development/python-modules/pynuki/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pynuki/default.nix b/pkgs/development/python-modules/pynuki/default.nix
index 5fd1cbb52e1c..413c19aa128b 100644
--- a/pkgs/development/python-modules/pynuki/default.nix
+++ b/pkgs/development/python-modules/pynuki/default.nix
@@ -2,26 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  uv-build,
   pynacl,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "pynuki";
-  version = "1.6.3";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pschmitt";
     repo = "pynuki";
     tag = version;
-    hash = "sha256-PF5FmAuPcJXq8gQ8HyzdtL2HiiUjueT+LAS1lYRvrwM=";
+    hash = "sha256-oEdR4Ze11IfNzNup8oOECDTIWPjjAyE/KhGdgAQZHGE=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.13.0,<0.14.0" "uv_build"
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [ uv-build ];
+
+  dependencies = [
     pynacl
     requests
   ];
