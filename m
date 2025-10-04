From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pysunspec2: fix test on 1.3.3
Date: Sat, 04 Oct 2025 16:21:45 +0000
Message-ID: <448570.patch.707c2034e1e6@nixpkgs.nixlore.dev>
In-Reply-To: <448570@nixpkgs.nixlore.dev>
References: <448570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448570/commits/707c2034e1e6a2f269d645da428155aee4cb07bb
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The imports of this test reference classes that are not present in the
current version of pymodbus in nixpkgs.
---
 pkgs/development/python-modules/pysunspec2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
index b9163d5327c6..eae4daa43782 100644
--- a/pkgs/development/python-modules/pysunspec2/default.nix
+++ b/pkgs/development/python-modules/pysunspec2/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pytestFlags = [
+    # This test relies on old pymodbus 2 version
+    "--ignore=sunspec2/tests/test_tls_client.py"
+  ];
+
   pythonImportsCheck = [ "sunspec2" ];
 
   meta = with lib; {
