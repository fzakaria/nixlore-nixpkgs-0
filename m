From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cmigemo: migrate to pyproject
Date: Tue, 09 Jun 2026 02:09:00 +0000
Message-ID: <529735.patch.dfb2dfada28e@nixpkgs.nixlore.dev>
In-Reply-To: <529735@nixpkgs.nixlore.dev>
References: <529735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529735/commits/dfb2dfada28e735bf24609ba076570ccb3e24ea8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmigemo/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmigemo/default.nix b/pkgs/development/python-modules/cmigemo/default.nix
index 1e957bce45be..1a41b1922808 100644
--- a/pkgs/development/python-modules/cmigemo/default.nix
+++ b/pkgs/development/python-modules/cmigemo/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   six,
   cmigemo,
   pytestCheckHook,
@@ -11,14 +12,16 @@
 buildPythonPackage (finalAttrs: {
   pname = "cmigemo";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     sha256 = "09j68kvcskav2cqb7pj12caksmj4wh2lhjp0csq00xpn0wqal4vk";
   };
 
-  propagatedBuildInputs = [ six ];
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
 
   preConfigure = ''
     export LDFLAGS="-L${cmigemo}/lib"
