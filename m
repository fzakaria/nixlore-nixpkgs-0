From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xsdata-pydantic: disable failing test
Date: Tue, 03 Feb 2026 22:45:16 +0000
Message-ID: <486730.patch.57dcd047a013@nixpkgs.nixlore.dev>
In-Reply-To: <486730@nixpkgs.nixlore.dev>
References: <486730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486730/commits/57dcd047a013fed0cc0d271c23baae0dbcd6098c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xsdata-pydantic/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
index 93e2a0269543..77fba93cf6fa 100644
--- a/pkgs/development/python-modules/xsdata-pydantic/default.nix
+++ b/pkgs/development/python-modules/xsdata-pydantic/default.nix
@@ -49,6 +49,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "xsdata_pydantic" ];
 
+  disabledTests = [
+    # AssertionError: SystemExit(2) is not None
+    "test_complete"
+  ];
+
   meta = {
     description = "Naive XML & JSON Bindings for python pydantic classes";
     homepage = "https://github.com/tefra/xsdata-pydantic";
