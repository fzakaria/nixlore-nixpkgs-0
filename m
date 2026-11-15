From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.serializable: enable tests
Date: Sun, 15 Nov 2026 02:40:54 +0000
Message-ID: <588448.patch.9bf9d2473e34@nixpkgs.nixlore.dev>
In-Reply-To: <588448@nixpkgs.nixlore.dev>
References: <588448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588448/commits/9bf9d2473e34c8fa676882dd551e8027949fd687
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 6359931e1351..93a1197e05c3 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytestCheckHook,
   setuptools,
   typechecks,
 }:
@@ -22,6 +23,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ typechecks ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "serializable" ];
 
   meta = {
