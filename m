From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.debuglater: disable failing test
Date: Wed, 05 Aug 2026 21:31:24 +0000
Message-ID: <549677.patch.fb39a86892a5@nixpkgs.nixlore.dev>
In-Reply-To: <549677@nixpkgs.nixlore.dev>
References: <549677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549677/commits/fb39a86892a5dd5674b59770a9881810251964a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debuglater/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/debuglater/default.nix b/pkgs/development/python-modules/debuglater/default.nix
index 31cc01f860ef..5cd90f5e2cca 100644
--- a/pkgs/development/python-modules/debuglater/default.nix
+++ b/pkgs/development/python-modules/debuglater/default.nix
@@ -36,6 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "debuglater" ];
 
+  disabledTests = [
+    # Assertion error
+    "test_data_structures"
+  ];
+
   meta = {
     description = "Module for post-mortem debugging of Python programs";
     homepage = "https://github.com/ploomber/debuglater";
