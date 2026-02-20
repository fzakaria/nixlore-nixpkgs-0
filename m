From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic_1: disable on 3.14 and newer
Date: Fri, 20 Feb 2026 17:21:44 +0000
Message-ID: <492530.patch.03722d1a8f6f@nixpkgs.nixlore.dev>
In-Reply-To: <492530@nixpkgs.nixlore.dev>
References: <492530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492530/commits/03722d1a8f6fe2d2c05efb82c982776a42668f3e
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/1.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index da0ff4c6f6a6..a5753f5ff525 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   cython,
@@ -26,6 +27,9 @@ buildPythonPackage rec {
   version = "1.10.24";
   pyproject = true;
 
+  # https://github.com/pydantic/pydantic/pull/12263
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
