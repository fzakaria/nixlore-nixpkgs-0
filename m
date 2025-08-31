From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.boost-histogram: update `nativeCheckInputs`
Date: Sun, 31 Aug 2025 09:16:03 +0000
Message-ID: <438836.patch.89accea40190@nixpkgs.nixlore.dev>
In-Reply-To: <438836@nixpkgs.nixlore.dev>
References: <438836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438836/commits/89accea40190cde9923a71862ff4ca0f2953bd71
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to match upstream. This enables more tests.
---
 pkgs/development/python-modules/boost-histogram/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index c6202a915a5b..d4550682f605 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -23,6 +23,9 @@
   # tests
   pytestCheckHook,
   pytest-benchmark,
+  pytest-xdist,
+  cloudpickle,
+  hypothesis,
 }:
 
 buildPythonPackage rec {
@@ -57,6 +60,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-benchmark
+    pytest-xdist
+    cloudpickle
+    hypothesis
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
