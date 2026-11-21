From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python315Packages.dill: disable
Date: Sat, 21 Nov 2026 22:07:53 +0000
Message-ID: <591501.patch.5cb4e46428e8@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/5cb4e46428e8130ad6374215b82ff4d433ecf7b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails in pickle on 3.15.
---
 pkgs/development/python-modules/dill/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
index b0bcdc3260fc..af6edc2463f5 100644
--- a/pkgs/development/python-modules/dill/default.nix
+++ b/pkgs/development/python-modules/dill/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
+  pythonAtLeast,
   setuptools,
 
   # passthru tests
@@ -15,6 +16,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.4.1";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.15";
+
   src = fetchFromGitHub {
     owner = "uqfoundation";
     repo = "dill";
