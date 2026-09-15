From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] j2lint: 1.2.0 -> 1.3.0
Date: Tue, 15 Sep 2026 16:20:39 +0000
Message-ID: <563629.patch.ce680ea1916f@nixpkgs.nixlore.dev>
In-Reply-To: <563629@nixpkgs.nixlore.dev>
References: <563629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563629/commits/ce680ea1916f15d4950d7c5ec31f36baa46ca816
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/j2lint/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/j2lint/default.nix b/pkgs/development/python-modules/j2lint/default.nix
index b8c82e86f471..9938c05024b0 100644
--- a/pkgs/development/python-modules/j2lint/default.nix
+++ b/pkgs/development/python-modules/j2lint/default.nix
@@ -1,30 +1,32 @@
 {
-  lib,
   buildPythonPackage,
-  jinja2,
-  setuptools,
   fetchFromGitHub,
+  jinja2,
+  lib,
+  pytest-cov-stub,
+  pytestCheckHook,
   rich,
+  setuptools,
+  typing-extensions,
   versionCheckHook,
-  pytestCheckHook,
-  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "j2lint";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
   src = fetchFromGitHub {
     owner = "aristanetworks";
     repo = "j2lint";
     rev = "v${version}";
-    hash = "sha256-/3hd2RnyxX4CsqWvsmGB/5QoeQIsFhtG3nntHer0or8=";
+    hash = "sha256-aT25Yq5GkQpZBgVNjYdV/afyqFanJkmqkDGMz2Yf+Ps=";
   };
 
   build-system = [ setuptools ];
   dependencies = [
     jinja2
     rich
+    typing-extensions
   ];
 
   nativeCheckInputs = [
