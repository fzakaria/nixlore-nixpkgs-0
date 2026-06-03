From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.async-generator: migrate to pyproject
Date: Wed, 03 Jun 2026 14:54:32 +0000
Message-ID: <527599.patch.cddf3325a5f1@nixpkgs.nixlore.dev>
In-Reply-To: <527599@nixpkgs.nixlore.dev>
References: <527599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527599/commits/cddf3325a5f18ec5ebdc46b80b0375e58f59f148
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-generator/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/async-generator/default.nix b/pkgs/development/python-modules/async-generator/default.nix
index f6de4c6d26cf..b1c42aedacc3 100644
--- a/pkgs/development/python-modules/async-generator/default.nix
+++ b/pkgs/development/python-modules/async-generator/default.nix
@@ -4,12 +4,13 @@
   fetchPypi,
   pythonAtLeast,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "async-generator";
   version = "1.10";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "async_generator";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-brs9EGwSkgqq5CzLb3h+9e79zdFm6j1ij6hHar5xIUQ=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = lib.optionals (pythonAtLeast "3.12") [ "test_aclose_on_unstarted_generator" ];
