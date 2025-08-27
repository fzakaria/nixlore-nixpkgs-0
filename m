From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.ropper: add optional-dependencies
Date: Wed, 27 Aug 2025 14:22:38 +0000
Message-ID: <437537.patch.f80ee4181c80@nixpkgs.nixlore.dev>
In-Reply-To: <437537@nixpkgs.nixlore.dev>
References: <437537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437537/commits/f80ee4181c800757f5663096b07481300b6b1870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ropper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ropper/default.nix b/pkgs/development/python-modules/ropper/default.nix
index 56ec4b5ebc43..4c8398a101d9 100644
--- a/pkgs/development/python-modules/ropper/default.nix
+++ b/pkgs/development/python-modules/ropper/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   capstone,
   filebytes,
+  keystone-engine,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -30,6 +31,10 @@ buildPythonPackage rec {
     filebytes
   ];
 
+  optional-dependencies = {
+    ropchain = [ keystone-engine ];
+  };
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "ropper" ];
