From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-protobuf: migrate to pyproject
Date: Fri, 10 Jul 2026 14:13:11 +0000
Message-ID: <540363.patch.f530f2e67469@nixpkgs.nixlore.dev>
In-Reply-To: <540363@nixpkgs.nixlore.dev>
References: <540363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540363/commits/f530f2e67469361668c8d2f5e72476a43292b063
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-protobuf/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-protobuf/default.nix b/pkgs/development/python-modules/types-protobuf/default.nix
index b05bba749eb5..35b7123f0f7b 100644
--- a/pkgs/development/python-modules/types-protobuf/default.nix
+++ b/pkgs/development/python-modules/types-protobuf/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   types-futures,
 }:
 
 buildPythonPackage rec {
   pname = "types-protobuf";
   version = "6.32.1.20260221";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "types_protobuf";
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-bV+wYKYWv7B2y7YbSzw5afX8i+xYEPmi9+ZI7ly8v24=";
   };
 
-  propagatedBuildInputs = [ types-futures ];
+  build-system = [ setuptools ];
+
+  dependencies = [ types-futures ];
 
   # Module doesn't have tests
   doCheck = false;
