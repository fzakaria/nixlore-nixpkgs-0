From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-fx: disable failing test
Date: Sun, 23 Nov 2025 13:00:04 +0000
Message-ID: <464257.patch.942cd800aefb@nixpkgs.nixlore.dev>
In-Reply-To: <464257@nixpkgs.nixlore.dev>
References: <464257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464257/commits/942cd800aefbedf1e90af77fe22522c8d6968b37
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index 7934e0c15312..04ad24d77aa3 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -87,6 +87,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyfx" ];
 
+  disabledTests = [
+    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
+    "test_start"
+  ];
+
   meta = with lib; {
     description = "Module to view JSON in a TUI";
     homepage = "https://github.com/cielong/pyfx";
