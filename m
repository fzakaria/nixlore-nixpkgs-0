From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baron: migrate to pyproject
Date: Sat, 06 Jun 2026 03:12:07 +0000
Message-ID: <528649.patch.4cf904558892@nixpkgs.nixlore.dev>
In-Reply-To: <528649@nixpkgs.nixlore.dev>
References: <528649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528649/commits/4cf90455889272f70140582c508bd085c42bcb14
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baron/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/baron/default.nix b/pkgs/development/python-modules/baron/default.nix
index 64f7af77b4a0..344c7624a008 100644
--- a/pkgs/development/python-modules/baron/default.nix
+++ b/pkgs/development/python-modules/baron/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   rply,
   pytestCheckHook,
   isPy3k,
@@ -10,14 +11,16 @@
 buildPythonPackage (finalAttrs: {
   pname = "baron";
   version = "0.10.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     sha256 = "af822ad44d4eb425c8516df4239ac4fdba9fdb398ef77e4924cd7c9b4045bc2f";
   };
 
-  propagatedBuildInputs = [ rply ];
+  build-system = [ setuptools ];
+
+  dependencies = [ rply ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
