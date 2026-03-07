From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex-chakra: add missing input
Date: Sat, 07 Mar 2026 08:24:44 +0000
Message-ID: <497486.patch.a4ee9a403111@nixpkgs.nixlore.dev>
In-Reply-To: <497486@nixpkgs.nixlore.dev>
References: <497486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497486/commits/a4ee9a4031112d17ea2be46344287fcb015cd600
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reflex-chakra/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
index 99f76ae0c952..47790a3543ee 100644
--- a/pkgs/development/python-modules/reflex-chakra/default.nix
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -3,8 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  reflex,
   pytestCheckHook,
+  reflex,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage rec {
@@ -21,7 +22,9 @@ buildPythonPackage rec {
 
   build-system = [
     hatchling
+    uv-dynamic-versioning
   ];
+
   dependencies = [ reflex ];
 
   pythonImportsCheck = [ "reflex_chakra" ];
