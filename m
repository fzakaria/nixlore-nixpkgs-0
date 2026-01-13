From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] xxh: modernize
Date: Tue, 13 Jan 2026 13:29:35 +0000
Message-ID: <479685.patch.15ff447455fb@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/15ff447455fb6d4bb1793bb28d45ca806201550e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxh/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
index 70e6e5b5e098..466b14ab2dac 100644
--- a/pkgs/by-name/xx/xxh/package.nix
+++ b/pkgs/by-name/xx/xxh/package.nix
@@ -5,7 +5,8 @@
   openssh,
   nixosTests,
 }:
-python3.pkgs.buildPythonApplication rec {
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "xxh";
   version = "0.8.14";
   pyproject = true;
@@ -13,19 +14,19 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "xxh";
     repo = "xxh";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Y1yTn0lZemQgWsW9wlW+aNndyTXGo46PCbCl0TGYspQ=";
   };
 
-  build-system = [
-    python3.pkgs.setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = [
-    python3.pkgs.pexpect
-    python3.pkgs.pyyaml
     openssh
-  ];
+  ]
+  ++ (with python3.pkgs; [
+    pexpect
+    pyyaml
+  ]);
 
   passthru.tests = {
     inherit (nixosTests) xxh;
@@ -34,7 +35,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Bring your favorite shell wherever you go through SSH";
     homepage = "https://github.com/xxh/xxh";
+    changelog = "https://github.com/xxh/xxh/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ pasqui23 ];
   };
-}
+})
