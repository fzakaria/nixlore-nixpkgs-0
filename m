From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.slh-dsa: enable tests
Date: Thu, 19 Mar 2026 21:58:32 +0000
Message-ID: <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
In-Reply-To: <501442@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442/commits/cd309a70a77e7e00d3d373d4758b101f482ccd8d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slh-dsa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index 8e28fe5f7f28..b28d4d02b8cb 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "slhdsa" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
   meta = {
     description = "Pure Python implementation of the SLH-DSA algorithm";
     homepage = "https://github.com/colinxu2020/slhdsa";
